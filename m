From: "liketechnik" <liketechnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: influxdb service (collectd) broken due to unsupported xen versions
Date: Mon, 31 Jan 2022 16:49:03 +0000
Message-ID: <157543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157543
X-GitHub-Login: liketechnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After updating my nixpkgs version to the latest commit of 21.1 I couldn't get my system to build.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set
```nix
services.influxdb = {
  enable = true;
};
```
2. Try to build the system
3. Get the following error:
```shell
sudo nixos-rebuild boot --flake .
[sudo] Passwort für florian:
building the system configuration...
warning: Git tree '/home/florian/Documents/programming/nix/system-configuration' is dirty
error: Package ‘xen-4.10.4’ in /nix/store/hdfjrcysq8zprj161jpffrf24yd77r3y-source/pkgs/applications/virtualization/xen/generic.nix:248 is marked as insecure, refusing to evaluate.


       Known issues:
        - This version of Xen has reached its end of life. See https://xenbits.xen.org/docs/unstable/support-matrix.html

       You can install it anyway by allowing this package, using the
       following methods:

       a) To temporarily allow all insecure packages, you can use an environment
          variable for a single invocation of the nix tools:

            $ export NIXPKGS_ALLOW_INSECURE=1

       b) for `nixos-rebuild` you can add ‘xen-4.10.4’ to
          `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
          like so:

            {
              nixpkgs.config.permittedInsecurePackages = [
                "xen-4.10.4"
              ];
            }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
          ‘xen-4.10.4’ to `permittedInsecurePackages` in
          ~/.config/nixpkgs/config.nix, like so:

            {
              permittedInsecurePackages = [
                "xen-4.10.4"
              ];
            }
(use '--show-trace' to show detailed location information)
```
### Expected behavior
My system continues to build, since I haven't mentioned xen anywhere in my configuration.

### Screenshots

### Additional context
This exact problem has been encountered on arm (where xen hasn't been/isn't available) in #148961.
The change to xen versions happened in #156701 (#156915 for 21.11).

### Notify maintainers

Possibly @peterhoeg, since he's the last person who touched the collectd dependency (which depends on xen...).

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/r117jrgb4nlfspk212gla8z5zgx45s22-nix-info
copying path '/nix/store/r117jrgb4nlfspk212gla8z5zgx45s22-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.2-xanmod1-tt, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157543
