From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative containers ignore networking.nameservers, even with privateNetwork=true
Date: Sat, 20 Sep 2025 00:24:33 +0000
Message-ID: <162686.c3314284500@nixpkgs.nixlore.dev>
In-Reply-To: <162686@nixpkgs.nixlore.dev>
References: <162686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162686#issuecomment-3314284500
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neither of the following seems to do anything for respecting container `nameservers`;

- `containers.<name>.networking.useHostResolvConf = false`
- `containers.<name>.networking.useHostResolvConf = lib.mkForce false`

...  because defining a custom `nameservers` entry like;

`containers.<name>.networking.useHostResolvConf.nameservers = [ "1.1.1.1" ]`

... all be ignored.

Worse though is between the time of OP and now doing the `containers.<name>.environment.etc."resolv.conf".text` trick now requires a `lib.mkForce` or one will pop error like;
```
       error: The option `containers.<name>.environment.etc."resolv.conf".source' has conflicting definition values:
       - In `/nix/store/<hash>-source/nixos/modules/system/etc/etc.nix': <derivation etc-resolv.conf>
       - In `/nix/store/<hash>-source/nixos/modules/system/boot/resolved.nix': "/run/systemd/resolve/stub-resolv.conf"
       Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/etc/nixos#nixosConfigurations."nixos".config.system.build.toplevel' --impure --no-link' returned non-zero exit status 1.
```
...  But even then, doing a `containers.<name>.environment.etc."resolv.conf".text = lib.mkForce "1.1.1.1"` still requires a `systemctl restart container@<name>.service` for the changes to take...  which is at least a solution :-\

`grep`-ing about in the dark over-here it seems the `useHostResolvConf` is fortunately present in a finite number of files;
```bash
grep -rinE useHostResolvConf /home/s0ands0/git/hub/NixOS/nixpkgs/wt/master/{lib,modules,nixos,pkgs} | grep -vE 'maintainers|tests'
#> NixOS/nixpkgs/wt/master/nixos/modules/tasks/network-interfaces.nix:738:    networking.useHostResolvConf = mkOption {
#> NixOS/nixpkgs/wt/master/nixos/modules/virtualisation/container-config.nix:26:    networking.useHostResolvConf = mkDefault true;
#> NixOS/nixpkgs/wt/master/nixos/modules/virtualisation/proxmox-lxc.nix:100:        useHostResolvConf = false;
#> NixOS/nixpkgs/wt/master/nixos/modules/config/resolvconf.nix:62:      "useHostResolvConf"
#> NixOS/nixpkgs/wt/master/nixos/modules/system/boot/stage-2.nix:12:  useHostResolvConf = config.networking.resolvconf.enable && config.networking.useHostResolvConf;
#> NixOS/nixpkgs/wt/master/nixos/modules/system/boot/stage-2.nix:23:      inherit useHostResolvConf;
#> NixOS/nixpkgs/wt/master/nixos/modules/system/boot/stage-2.nix:30:        ++ lib.optional useHostResolvConf pkgs.openresolv
#> NixOS/nixpkgs/wt/master/nixos/modules/system/boot/stage-2-init.sh:105:    if [ -n "@useHostResolvConf@" ] && [ -e /etc/resolv.conf ]; then
#> NixOS/nixpkgs/wt/master/nixos/modules/system/boot/resolved.nix:177:          assertion = !config.networking.useHostResolvConf;
```
...  provided this annoys me enough I might sink a bit more time into investigating this x-)

> Oh, and before I forget about reproducibility of results, the above `grep`-ing is from commit `6a97dcd844b4daf932697f34ab6bd6538b3d291c`, and my system's `flake.lock` is targeting `rev = "0d7c15863b251a7a50265e57c1dca1a7add2e291"`

---

## Edit 2025-09-20 00:43 UTC

That `resolvconf.nix` module seemed promising, but my hopes were not to be made real because the following, even after a restart of container, didn't result in changes being propagated;
```nix
containers.<name> = rec {
  localAddress = "192.168.2.3";
  privateNetwork = true;

  network = {
    useHostResolvConf = lib.mkForce false;

    resolvconf = {
      enable = true;
      extraConfig = ''
        nameserver ${localAddress}
      '';
    };
  };
}
```
...  Hmm, seems `containers.<name>.network.resolvconf.enable = true` all by itself causes errors, which might be why customizations don't show up;
```
$ systemctl status resolvconf.service
× resolvconf.service - resolvconf update
     Loaded: loaded (/etc/systemd/system/resolvconf.service; enabled; preset: ignored)
     Active: failed (Result: exit-code) since Fri 2025-09-19 18:01:39 PDT; 7s ago
 Invocation: 9f721fb3e7364db8b63caa08c4fbd846
    Process: 161 ExecStart=/nix/store/<hash>-unit-script-resolvconf-start/bin/resolvconf-start (code=exited, status=127)
   Main PID: 161 (code=exited, status=127)
         IO: 0B read, 0B written
   Mem peak: 1.7M
        CPU: 10ms

Warning: some journal files were not opened due to insufficient permissions.
```
## Edit 2025-09-20 17:29 UTC

Smells like I had skill issues with defining `systemd-resolved` stuff, here be what's half-way working to define configs and totally failing for actual use;
```nix
{ ... }:
let
  stateVersion = "25.05";
  containerName = "test-resolve-conf";
in
{
  ## https://nixos.org/manual/nixos/stable/#sec-container-networking
  networking = {
    networkmanager.unmanaged = [ "interface-name:ve-*" ];
    nat = {
      enable = true;
      ## Each `containers.<name>` that defines `privateNetwork = true` gets an interface of `ve-<name>`
      internalInterfaces = [ "ve-+" ];
      ## Use `ip addr show` to find host interface
      externalInterface = "enp1s0";
    };
  };

  containers.${containerName} = rec {
    autoStart = false;
    privateNetwork = true;

    ## This will bind to host via interface like: `ve-${containerName}@if2`
    hostAddress = "192.168.3.1";
    ## This will bind to guest via interface like: `eth0@if6`
    localAddress = "192.168.1.2";

    config =
      { lib, pkgs, ... }:
      {
        system.stateVersion = stateVersion;
        networking = {
          firewall = {
            enable = false;
          };
          hostName = containerName;
          useHostResolvConf = lib.mkForce false;
        };

        services.resolved = {
          enable = true;
          extraConfig = ''
            nameserver ${localAddress}
            nameserver 1.1.1.1
          '';
        };

        services.openssh = {
          enable = true;
          settings = {
            PasswordAuthentication = false;
            KbdInteractiveAuthentication = false;
            PermitRootLogin = "no";
            AllowUsers = [ "s0ands0" ];
          };
        };

        users.users.s0ands0 = {
          isNormalUser = true;
          description = "dirty rotten so-and-so";
          openssh.authorizedKeys.keyFiles = [
            ## Adjustment likely necessary
            ../services/openssh/id_rsa.pub
          ];
          packages = with pkgs; [ dig ];
        };
      };
  };
}
```
Rebuild, restart, and SSH into container;
```bash
nixos-rebuild switch  --impure --flake . &&
  systemctl restart container@test-resolve-conf.service &&
  ssh test-resolve-conf.containers
```
Check container is running `resolved`;
```bash
systemctl status systemd-resolved.service
#> ● systemd-resolved.service - Network Name Resolution
#>      Loaded: loaded (/etc/systemd/system/systemd-resolved.service; enabled; preset: ignored)
#>     Drop-In: /nix/store/ybd308p09g6r8lq1r3ra94xb39pakvhf-system-units/systemd-resolved.service.d
#>              └─overrides.conf
#>      Active: active (running) since Sat 2025-09-20 10:17:13 PDT; 1min 0s ago
#>  Invocation: 0988d445e77b443ea5fbe2d501859823
#>        Docs: man:systemd-resolved.service(8)
#>              man:org.freedesktop.resolve1(5)
#>              https://systemd.io/WRITING_NETWORK_CONFIGURATION_MANAGERS
#>              https://systemd.io/WRITING_RESOLVER_CLIENTS
#>    Main PID: 73 (systemd-resolve)
#>      Status: "Processing requests..."
#>          IO: 0B read, 0B written
#>       Tasks: 1 (limit: 11821)
#>      Memory: 4.1M (peak: 5M)
#>         CPU: 159ms
#>      CGroup: /system.slice/systemd-resolved.service
#>              └─73 /nix/store/acjdidq41qig9khxcm7gx1d7brzjs249-systemd-257.8/lib/systemd/systemd-resolved
#>
#> Warning: some journal files were not opened due to insufficient permissions.
```
Check container `systemd-resolved` config file was modified as directed;
```bash
cat /etc/systemd/resolved.conf
#> [Resolve]
#>
#>
#>
#> LLMNR=true
#> DNSSEC=false
#> DNSOverTLS=false
#> nameserver 192.168.1.2
#> nameserver 1.1.1.1
```
...  Above, within this sub-section/update, all seem to be doing expecting things.

Below be where stuff goes awry...

No can `dig google.com`;
```bash
dig google.com
#> ;; communications error to 127.0.0.53#53: timed out
#> ;; communications error to 127.0.0.53#53: timed out
#> ;; communications error to 127.0.0.53#53: timed out
#>
#> ; <<>> DiG 9.20.13 <<>> google.com
#> ;; global options: +cmd
#> ;; no servers could be reached
```
And checking _classy_ `/etc/resolv.conf` exposes maybe why;
```bash
cat /etc/resolv.conf
#> # This is /run/systemd/resolve/stub-resolv.conf managed by man:systemd-resolved(8).
#> # ...
#> nameserver 127.0.0.53
#> options edns0 trust-ad
#> search .
```
So while it seems possible to start `systemd-resolved.service` within a container, something ain't respecting its configs.
