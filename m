From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enabling 'xmr-stak' service results in build error
Date: Fri, 22 Sep 2023 14:26:13 +0000
Message-ID: <256703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256703
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When attempting to enable the 'xmr-stak' service in the NixOS configuration by setting `services.xmr-stak.enable = true;` and then running `nixos-rebuild switch`, an error is encountered. This issue aims to report the error and seek resolution.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add `services.xmr-stak.enable = true;` to the NixOS configuration.
2. Run: `nixos-rebuild switch`.

### Expected behavior
The 'xmr-stak' service should be able to install its required files and binaries into the system, and the rebuild process should proceed without encountering any errors.

### Error Details:
The error message received during the execution is as follows:
```nix
[user@system:~]$ doas nixos-rebuild switch
building Nix...
building the system configuration...
error:
       … while calling the 'head' builtin

         at /nix/store/vkkna3cgzxd1nm0qka0xvpllszyacriy-nixos/nixos/lib/attrsets.nix:820:11:

          819|         || pred here (elemAt values 1) (head values) then
          820|           head values
             |           ^
          821|         else

       … while evaluating the attribute 'value'

         at /nix/store/vkkna3cgzxd1nm0qka0xvpllszyacriy-nixos/nixos/lib/modules.nix:800:9:

          799|     in warnDeprecation opt //
          800|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          801|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: function 'anonymous lambda' called with unexpected argument 'cudaSupport'

       at /nix/store/vkkna3cgzxd1nm0qka0xvpllszyacriy-nixos/nixos/pkgs/applications/misc/xmr-stak/default.nix:1:1:

            1| { stdenv, lib, fetchpatch
             | ^
            2| , fetchFromGitHub, cmake, libmicrohttpd, openssl         
```

### Notify maintainers

@bfortz, @trofi

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.3-xanmod1, NixOS, 23.11 (Tapir), 23.11pre525972.ace5093e36ab`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256703
