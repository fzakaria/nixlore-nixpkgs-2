From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cosmic-{comp,panel,applets}: init
Date: Sat, 26 Aug 2023 04:46:01 +0000
Message-ID: <251365.rc1306321986@nixpkgs.nixlore.dev>
In-Reply-To: <251365.patch.d339e621cc3a@nixpkgs.nixlore.dev>
References: <251365@nixpkgs.nixlore.dev> <251365.patch.d339e621cc3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251365#discussion_r1306321986
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/cosmic/applets/default.nix b/pkgs/applications/window-managers/cosmic/applets/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  justFlags = [ "--set" "prefix" (placeholder "out") ];
> +
> +  # Force linking to libwayland-client, which is always dlopen()ed.
> +  RUSTFLAGS = map (a: "-C link-arg=${a}") [
> +    "-Wl,--push-state,--no-as-needed"
> +    "-lwayland-client"
> +    "-Wl,--pop-state"
> +  ];

The `build.rs` actions are getting these flags too.

Even in situations that aren't a "true cross compile" (e.g. where the `hostPlatform` just adds more compiler flags, or `build.canExec host`), our `setup.sh` will exclude the `hostPlatform` libraries from the `-L` flags for `build.rs` if the platforms aren't exactly equal, which leads to a link failure:

```
... "-Wl,-z,relro,-z,now" "-nodefaultlibs" "-Wl,--push-state,--no-as-needed" "-L/nix/store/6lnzl3lvlrcq42lsmzp71l6z96hfl1jh-libglvnd-aarch64-unknown-linux-gnu-1.6.0/lib" "-lEGL" "-Wl,--pop-state"
  = note: /nix/store/fgw8jmmqi48b1jrzcnlvmxf61b66y0qa-binutils-2.40/bin/ld: skipping incompatible /nix/store/6lnzl3lvlrcq42lsmzp71l6z96hfl1jh-libglvnd-aarch64-unknown-linux-gnu-1.6.0/lib/libEGL.so when searching for -lEGL
          /nix/store/fgw8jmmqi48b1jrzcnlvmxf61b66y0qa-binutils-2.40/bin/ld: cannot find -lEGL: No such file or directory
```

Ofborg hit the same problem when I summoned it: https://github.com/NixOS/nixpkgs/pull/251365/checks?check_run_id=16233895854

Fix below, but it depends on `toRustTargetForUseInEnvVars` from https://github.com/NixOS/nixpkgs/pull/251539 .

```patch
diff --git a/pkgs/applications/window-managers/cosmic/applets/default.nix b/pkgs/applications/window-managers/cosmic/applets/default.nix
index 9b7f627fba48..cb52224a6784 100644
--- a/pkgs/applications/window-managers/cosmic/applets/default.nix
+++ b/pkgs/applications/window-managers/cosmic/applets/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, cargo, just, pkg-config, rustPlatform
+{ lib, stdenv, fetchFromGitHub, rust, cargo, just, pkg-config, rustPlatform
 , dbus, glib, libxkbcommon, pulseaudio, wayland
 , unstableGitUpdater
 , util-linux
@@ -41,7 +41,7 @@ stdenv.mkDerivation {
   justFlags = [ "--set" "prefix" (placeholder "out") ];

   # Force linking to libwayland-client, which is always dlopen()ed.
-  RUSTFLAGS = map (a: "-C link-arg=${a}") [
+  "CARGO_TARGET_${rust.lib.toRustTargetForUseInEnvVars stdenv.hostPlatform}_RUSTFLAGS" = map (a: "-C link-arg=${a}") [
     "-Wl,--push-state,--no-as-needed"
     "-lwayland-client"
     "-Wl,--pop-state"
diff --git a/pkgs/applications/window-managers/cosmic/comp/default.nix b/pkgs/applications/window-managers/cosmic/comp/default.nix
index 259b0bb3f2ee..41c147ddb959 100644
--- a/pkgs/applications/window-managers/cosmic/comp/default.nix
+++ b/pkgs/applications/window-managers/cosmic/comp/default.nix
@@ -1,4 +1,4 @@
-{ lib, rustPlatform, fetchFromGitHub, makeBinaryWrapper, pkg-config
+{ lib, stdenv, rust, rustPlatform, fetchFromGitHub, makeBinaryWrapper, pkg-config
 , libinput, libglvnd, libxkbcommon, mesa, seatd, udev, wayland, xorg
 , unstableGitUpdater
 }:
@@ -37,7 +37,7 @@ rustPlatform.buildRustPackage {
   # Force linking to libEGL, which is always dlopen()ed, and to
   # libwayland-client, which is always dlopen()ed except by the
   # obscure winit backend.
-  RUSTFLAGS = map (a: "-C link-arg=${a}") [
+  "CARGO_TARGET_${rust.lib.toRustTargetForUseInEnvVars stdenv.hostPlatform}_RUSTFLAGS" = map (a: "-C link-arg=${a}") [
     "-Wl,--push-state,--no-as-needed"
     "-lEGL"
     "-lwayland-client"
diff --git a/pkgs/applications/window-managers/cosmic/panel/default.nix b/pkgs/applications/window-managers/cosmic/panel/default.nix
index 8743a9555111..fab3f55eaeca 100644
--- a/pkgs/applications/window-managers/cosmic/panel/default.nix
+++ b/pkgs/applications/window-managers/cosmic/panel/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, cargo, just, pkg-config, rustPlatform
+{ lib, stdenv, fetchFromGitHub, rust, cargo, just, pkg-config, rustPlatform
 , libglvnd, libxkbcommon, wayland
 , unstableGitUpdater
 }:
@@ -33,7 +33,7 @@ stdenv.mkDerivation {
   justFlags = [ "--set" "prefix" (placeholder "out") ];

   # Force linking to libEGL, which is always dlopen()ed.
-  RUSTFLAGS = map (a: "-C link-arg=${a}") [
+  "CARGO_TARGET_${rust.lib.toRustTargetForUseInEnvVars stdenv.hostPlatform}_RUSTFLAGS" = map (a: "-C link-arg=${a}") [
     "-Wl,--push-state,--no-as-needed"
     "-lEGL"
     "-Wl,--pop-state"
```
