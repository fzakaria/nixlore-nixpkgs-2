From: "benwbooth" <benwbooth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Change to sssd.nix causes nixos build scripts to fail with error
Date: Sun, 21 Jun 2020 17:13:15 +0000
Message-ID: <91242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91242
X-GitHub-Login: benwbooth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

I created a Dockerfile for building a custom nixos Docker image out of the nixos/nix Docker image on Docker hub. A few weeks ago it was building fine using nixos/nix:2.3.4. But I noticed that with the latest nixos/nix:latest, I was getting the following error message when building nixos:

> #10 1.430 error: while evaluating the attribute 'config.system.build.toplevel' at /root/.nix-defexpr/channels/nixpkgs/nixos/modules/system/activation/top-level.nix:280:5:
> #10 1.430 while evaluating 'foldr' at /root/.nix-defexpr/channels/nixpkgs/lib/lists.nix:52:20, called from /root/.nix-defexpr/channels/nixpkgs/nixos/modules/system/activation/top-level.nix:130:12:
> #10 1.430 while evaluating 'fold'' at /root/.nix-defexpr/channels/nixpkgs/lib/lists.nix:55:15, called from /root/.nix-defexpr/channels/nixpkgs/lib/lists.nix:59:8:
> #10 1.430 while evaluating anonymous function at /root/.nix-defexpr/channels/nixpkgs/nixos/modules/system/activation/top-level.nix:123:50, called from undefined position:
> #10 1.430 while evaluating the attribute 'assertion' at /root/.nix-defexpr/channels/nixpkgs/nixos/modules/config/nsswitch.nix:101:9:
> #10 1.430 while evaluating the attribute 'system.nssModules.path' at /root/.nix-defexpr/channels/nixpkgs/nixos/modules/config/nsswitch.nix:24:11:
> #10 1.430 while evaluating 'makeSearchPathOutput' at /root/.nix-defexpr/channels/nixpkgs/lib/strings.nix:142:5, called from /root/.nix-defexpr/channels/nixpkgs/nixos/modules/config/nsswitch.nix:24:18:
> #10 1.430 while evaluating 'makeSearchPath' at /root/.nix-defexpr/channels/nixpkgs/lib/strings.nix:122:5, called from /root/.nix-defexpr/channels/nixpkgs/lib/strings.nix:142:11:
> #10 1.430 while evaluating the attribute 'mergedValue' at /root/.nix-defexpr/channels/nixpkgs/lib/modules.nix:415:5:
> #10 1.430 The option value `system.nssModules' in `/root/.nix-defexpr/channels/nixpkgs/nixos/modules/services/misc/sssd.nix' is not of type `list of paths'.

> #10 ERROR: executor failed running [/bin/sh -c export NIX_PATH=$NIX_PATH:/root/.nix-defexpr/channels:nixpkgs=/nix/var/nix/profiles/per-user/root/channels/nixos:nixos-config=/etc/nixos/configuration.nix:/nix/var/nix/profiles/per-user/root/channels && export NIXOS_CONFIG=/etc/nixos/configuration.nix && nix-env --set -I nixpkgs=$HOME/.nix-defexpr/channels/nixpkgs -f '<nixpkgs/nixos>' -p /nix/var/nix/profiles/system -A system --show-trace]: runc did not terminate sucessfully

Looking at the changes to `nixpkgs/nixos/modules/services/misc/sssd.nix`, I discovered that changing line 72 from
```
system.nssModules = pkgs.sssd;
```
back to
```
system.nssModules = optional cfg.enable pkgs.sssd;
```
fixed the problem. It looks like this was changed on May 9 to remove redundant condition:

https://github.com/NixOS/nixpkgs/commit/90bc3ec9b97ef3fb0ea6f34916bea1db780f110f

But removing the redundant condition causes the assertion in `nixpkgs/nixos/modules/config/nsswitch.nix` to fail due to the scripts now complaining that `system.nssModules` is not of type `list of paths`.

Any chance we can get that line reverted?

Thanks!

**To Reproduce**
Steps to reproduce the behavior:
1. ...
2. ...
3. ...

**Expected behavior**
A clear and concise description of what you expected to happen.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: sssd nsswitch
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91242
