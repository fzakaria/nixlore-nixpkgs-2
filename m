From: "shaunsingh" <shaunsingh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cl-cffi-gtk: fails to build on `aarch64-darwin` due to `NSInternalInconsistencyException`
Date: Wed, 07 Dec 2022 12:55:18 +0000
Message-ID: <204986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204986
X-GitHub-Login: shaunsingh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix shell nixpkgs#lispPackages_new.sbclPackages.cl-cffi-gtk`

### Build log
```
; wrote /private/tmp/nix-build-cl-cffi-gtk-20201220-git.drv-0/source/gtk/gtk.resource-files-tmpRX2XGI9U.fasl
; compilation finished in 0:00:00.006
; compiling file "/nix/store/vm5sxp4qrn52bqs44zk3jcg8268l4rbp-source/gtk/gtk.init.lisp" (written 01 JAN 1970 12:00:01 AM):

; wrote /private/tmp/nix-build-cl-cffi-gtk-20201220-git.drv-0/source/gtk/gtk.init-tmpT2A3PQL9.fasl
; compilation finished in 0:00:00.009
2022-12-07 12:49:44.960 sbcl[71137:710227] *** Terminating app due to uncaught exception 'NSInternalInconsistencyException', reason: 'Critical error: required built-in appearance SystemAppearance not found'
*** First throw call stack:
(
        0   CoreFoundation                      0x0000000199f053f8 __exceptionPreprocess + 176
        1   libobjc.A.dylib                     0x0000000199a52ea8 objc_exception_throw + 60
        2   CoreFoundation                      0x0000000199f0529c +[NSException exceptionWithName:reason:userInfo:] + 0
        3   AppKit                              0x000000019d0d784c __33+[NSAppearance _initializeCoreUI]_block_invoke + 88
        4   libdispatch.dylib                   0x0000000199c24504 _dispatch_client_callout + 20
        5   libdispatch.dylib                   0x0000000199c25d50 _dispatch_once_callout + 32
        6   AppKit                              0x000000019d0f7c40 +[NSAppearance _aquaAppearance] + 60
        7   AppKit                              0x000000019d0d6fc4 +[NSAppearance appearanceNamed:] + 32
        8   AppKit                              0x000000019d0d6810 -[NSSystemAppearanceProxy init] + 124
        9   AppKit                              0x000000019d0d6784 __38+[NSSystemAppearanceProxy systemProxy]_block_invoke + 24
        10  libdispatch.dylib                   0x0000000199c24504 _dispatch_client_callout + 20
        11  libdispatch.dylib                   0x0000000199c25d50 _dispatch_once_callout + 32
        12  AppKit                              0x000000019d0d6768 +[NSSystemAppearanceProxy systemProxy] + 64
        13  AppKit                              0x000000019d0d66f4 -[NSApplication(NSApplicationAppearance_Internal) _registerForAppearanceNotifi>
        14  AppKit                              0x000000019d0d445c -[NSApplication init] + 544
        15  AppKit                              0x000000019d0d4070 +[NSApplication sharedApplication] + 128
        16  libgdk-3.0.dylib                    0x0000000104c8f3ec _gdk_quartz_display_open + 176
        17  libgdk-3.0.dylib                    0x0000000104c4ab28 gdk_display_manager_open_display + 720
        18  libgdk-3.0.dylib                    0x0000000104c481b4 gdk_display_open + 28
        19  libgdk-3.0.dylib                    0x0000000104c3b6b4 gdk_display_open_default + 100
        20  libgtk-3.0.dylib                    0x0000000105e75a54 gtk_init_check + 56
        21  ???                                 0x000000700818e11c 0x0 + 481172185372
)
libc++abi: terminating with uncaught exception of type NSException
fatal error encountered in SBCL pid 71137 pthread 0x1f5013500:
SIGABRT received.
```

### Additional context
Add any other context about the problem here.

### Notify maintainers
@Uthar 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.2.0, macOS 13.1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(shauryasingh): `""`
 - channels(root): `"nixpkgs-21.11pre330454.9cae36cff14"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/204986
