From: "puppe" <puppe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Invalid regular expression breaks kresd NixOS module
Date: Wed, 26 Jan 2022 14:38:28 +0000
Message-ID: <156861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156861
X-GitHub-Login: puppe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

There is an error in the kresd NixOS module. The changed regular expression introduced in #153610 is invalid.
```
error: invalid regular expression '([0-9.]+):([0-9]+)()'

       at /nix/store/ldq0kzflyiy4ip2l1fpdqbhsgcrpal3x-source/nixos/modules/services/networking/kresd.nix:12:13:

           11|   mkListen = kind: addr: let
           12|     al_v4 = builtins.match "([0-9.]+):([0-9]+)()" addr;
             |             ^
           13|     al_v6 = builtins.match "\\[(.+)]:([0-9]+)(%.*|$)" addr;
```
### Steps To Reproduce

Steps to reproduce the behavior:

1. Add the following to a NIxOS configuration: `services.kresd.enable = true;`
2. Evaluate the configuration.

### Expected behavior

I guess, the regular expression should not be invalid and thereby should not cause an error during evaluation.

### Additional context

This can also be reproduced in `nix repl`:
```
nix-repl> builtins.match "([0-9.]+):([0-9]+)()" "127.0.0.1:53"
error: invalid regular expression '([0-9.]+):([0-9]+)()'

       at «string»:1:1:

            1| builtins.match "([0-9.]+):([0-9]+)()" "127.0.0.1:53"
             | ^
            2|


```
### Notify maintainers

@vcunat
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.2.0, macOS 12.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.5.1`
 - channels(root): `"nixpkgs-22.05pre345162.81f05d871fa"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/156861
