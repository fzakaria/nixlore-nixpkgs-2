From: "minorsecond" <minorsecond@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Virtualbox
Date: Fri, 11 Aug 2023 14:57:57 +0000
Message-ID: <248548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248548
X-GitHub-Login: minorsecond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Set virtualisation.virtualbox.host.enableExtensionPack = true;
2. `nixos-rebuild switch`
3. See the compilation error below

### Build log
```
kBuild: Linking vboxjxpcom.jar
kmk: *** Exiting with status 2
kBuild: Compiling VBox-xpcom-ds - /build/VirtualBox-7.0.8/src/libs/xpcom18a4/xpcom/ds/nsStaticNameTable.cpp
<built-in>: internal compiler error: Segmentation fault
0x1b9d527 diagnostic_impl(rich_location*, diagnostic_metadata const*, int, char const*, __va_list_tag (*) [1], diagnostic_t)
        ???:0
0x1b9e377 internal_error(char const*, ...)
        ???:0
0xdd8d8f crash_signal(int)
        ???:0
g++: internal compiler error: Segmentation fault signal terminated program cc1plus
Please submit a full bug report, with preprocessed source (by using -freport-bug).
See <https://gcc.gnu.org/bugs/> for instructions.
kmk: *** [/build/VirtualBox-7.0.8/kBuild/footer-pass2-compiling-targets.kmk:277: /build/VirtualBox-7.0.8/out/linux.amd64/release/obj/VBox-xpcom-ds/xpcom/ds/nsStaticNameTable.o] Error 4
error: builder for '/nix/store/jxgy0xy8mdzal2gv6aiiachz63fnxh91-virtualbox-7.0.8.drv' failed with exit code 2
error: 1 dependencies of derivation '/nix/store/9gjasdy2xaqk6w4mk16wmpl1dcdagah3-nixos-system-nixos-23.05.2664.9034b46dc4c7.drv' failed to build
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

@svanderburg

### Metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.1.44, NixOS, 23.05 (Stoat), 23.05.2664.9034b46dc4c7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248548
