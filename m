From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu: Add support for `-display dbus` on Linux
Date: Mon, 17 Oct 2022 01:13:00 +0000
Message-ID: <196314.rc996543091@nixpkgs.nixlore.dev>
In-Reply-To: <196314.rc996526377@nixpkgs.nixlore.dev>
References: <196314@nixpkgs.nixlore.dev> <196314.rc996526377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196314#discussion_r996543091
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -27,6 +27,7 @@
>  , tpmSupport ? true
>  , uringSupport ? stdenv.isLinux, liburing
>  , canokeySupport ? false, canokey-qemu
> +, dbusDisplaySupport ? stdenv.isLinux

Good question! I assumed dbus was mostly a Linux-specific thing, though maybe it isn't.

Just tried to build on aarch64-darwin:
```sh
env NIX_PATH=nixpkgs=https://github.com/bergkvist/nixpkgs/archive/qemu-dbus-display.tar.gz \
nix-shell -p "qemu.override { dbusDisplaySupport = true; }"
```

Though it seems to require some extra libraries (`epoxy/egl` and `gbm`)
```
../meson.build:1673:0: ERROR: Feature dbus_display cannot be enabled: -display dbus requires epoxy/egl and gbm

A full log can be found at /private/tmp/nix-build-qemu-7.1.0.drv-0/qemu-7.1.0/build/meson-logs/meson-log.txt

ERROR: meson setup failed

error: builder for '/nix/store/sxjg4blcvzi8l16fcvxwmj1y9d4k7gkg-qemu-7.1.0.drv' failed with exit code 1;
       last 10 log lines:
       > Run-time dependency fuse3 found: NO (tried pkgconfig)
       > Run-time dependency libbpf found: NO (tried pkgconfig)
       > Has header "IOKit/storage/IOMedia.h" : YES
       >
       > ../meson.build:1673:0: ERROR: Feature dbus_display cannot be enabled: -display dbus requires epoxy/egl and gbm
       >
       > A full log can be found at /private/tmp/nix-build-qemu-7.1.0.drv-0/qemu-7.1.0/build/meson-logs/meson-log.txt
       >
       > ERROR: meson setup failed
       >
       For full logs, run 'nix log /nix/store/sxjg4blcvzi8l16fcvxwmj1y9d4k7gkg-qemu-7.1.0.drv'.
```
