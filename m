From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VirtualBox won't build with extensionPack
Date: Sat, 12 Mar 2022 12:33:23 +0000
Message-ID: <163831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163831
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Can't compile VirtualBox on `nixos-unstable` with `virtualisation.virtualbox.host.enableExtensionPack = true`.
```console
...
The failing command:
$(QUIET)$(REDIRECT) -wo $@ -- $(SED) -f $< $(filter %.h,$^)
kmk: *** Deleting file '/build/VirtualBox-6.1.30/out/linux.amd64/release/obj/Runtime/errmsgdata.h'
kBuild: Generating /build/VirtualBox-6.1.30/out/linux.amd64/release/obj/Runtime/errmsgdata.h
kmk: *** [/build/VirtualBox-6.1.30/src/VBox/Runtime/Makefile.kmk:3685: /build/VirtualBox-6.1.30/out/linux.amd64/release/obj/Runtime/errmsgdata.h] Segmentation fault
kmk: *** Waiting for unfinished jobs....
kBuild: Compiling RuntimeBldProg - /build/VirtualBox-6.1.30/src/VBox/Runtime/common/err/errinfo.cpp
kBuild: Compiling RuntimeBldProg - /build/VirtualBox-6.1.30/src/VBox/Runtime/common/err/errinfolog.cpp
kBuild: Compiling RuntimeBldProg - /build/VirtualBox-6.1.30/src/VBox/Runtime/common/dbg/dbgmoddwarf.cpp
kmk: *** Exiting with status 2
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Add these config options:
```nix
virtualisation.virtualbox.host = {
  enable = true;
  enableExtensionPack = true;
};
```
2. Build configuration

### Expected behavior
Should compile with no issue.

### Additional context
This issue exists already a while.

### Notify maintainers
@svanderburg

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.96-hardened1, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0pre20220127_558c4ee`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/163831
