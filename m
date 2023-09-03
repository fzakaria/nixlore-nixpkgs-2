From: "Ashvith10" <Ashvith10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ORPort not set in torc, even when set explicitly in `configuration.nix`
Date: Sun, 03 Sep 2023 06:05:09 +0000
Message-ID: <253051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253051
X-GitHub-Login: Ashvith10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Despite `ORPort` being set explicitly in `services.tor.settings.ORPort`, it won't show in the resulting `torc` file created in nix store. This issue is caused when `BridgeRelay` is set to `true`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add basic tor config to `configuration.nix`:
```nix
services = {
  tor = {
    enable = true;
    settings = {
      ORPort = 9001;
      SOCKSPort = 9050;
      BridgeRelay = true;
      ServerTransportPlugin = {
        transports = [ "obfs4" ];
        exec = "${pkgs.obfs4}/bin/obfs4proxy";
      };
      ServerTransportListenAddr = "obfs4 0.0.0.0:9001";
      ExtORPort = "auto";
      ContactInfo = "info@tor.org";
      Nickname = "nickname";
    };
  };
};
```
2. Run `nixos-rebuild switch`
3. View logs with `journalctl -xeu "tor"`:
```console
Sep 03 11:32:43 nixos systemd[1]: Starting Tor Daemon...
░░ Subject: A start job for unit tor.service has begun execution
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A start job for unit tor.service has begun execution.
░░ 
░░ The job identifier is 49301.
Sep 03 11:32:43 nixos tor[170493]: Sep 03 11:32:43.112 [notice] Tor 0.4.7.13 running on Linux with Libevent 2.1.12-stable, OpenSSL 3.0.10, Zlib 1.2.13, Liblzma 5.4.3, Libzstd 1.5.5 and Glibc 2.37 as libc.
Sep 03 11:32:43 nixos tor[170493]: Sep 03 11:32:43.112 [notice] Tor can't help you if you use it wrong! Learn how to be safe at https://support.torproject.org/faq/staying-anonymous/
Sep 03 11:32:43 nixos tor[170493]: Sep 03 11:32:43.112 [notice] Read configuration file "/nix/store/5csczihrlzrhblwl4hcjl91m71ljd0wh-torrc".
Sep 03 11:32:43 nixos tor[170493]: Sep 03 11:32:43.113 [warn] Failed to parse/validate config: BridgeRelay is 1, ORPort is not set. This is an invalid combination.
Sep 03 11:32:43 nixos tor[170493]: Sep 03 11:32:43.113 [err] Reading config failed--see warnings above.
```
4. View the generated torc file
```console
cat /nix/store/5csczihrlzrhblwl4hcjl91m71ljd0wh-torrc
AutomapHostsSuffixes .onion,.exit
BridgeRelay 1
ContactInfo info@tor.org
DataDirectory /var/lib/tor
ExitPolicy reject *:*
ExtORPort auto
GeoIPFile /nix/store/i8xlraybgiqr37kw7hhslj60vxjx4jq3-tor-0.4.7.13-geoip/share/tor/geoip
GeoIPv6File /nix/store/i8xlraybgiqr37kw7hhslj60vxjx4jq3-tor-0.4.7.13-geoip/share/tor/geoip6
Nickname nickname
PublishServerDescriptor 0
SOCKSPort 0
ServerTransportListenAddr obfs4 0.0.0.0:9001
ServerTransportPlugin obfs4 exec /nix/store/n792myndals2syg2qc5hkym97xaviny6-obfs4-0.0.14/bin/obfs4proxy
ShutdownWaitLength 30
```
(As you can see, ORPort is missing for some reason)

### Expected behavior
Tor should work as expected

### Screenshots
\-

### Additional context
\-

### Notify maintainers
@thoughtpolice
@joachifm

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.47, NixOS, 23.05 (Stoat), 23.05.3085.2ab91c8d65c0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/253051
