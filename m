From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minimal-bootstrap: make sources a non-tarballs.nixos.org FOD
Date: Mon, 26 Jun 2023 08:34:43 +0000
Message-ID: <238357.rc1241825824@nixpkgs.nixlore.dev>
In-Reply-To: <238357.rc1240908487@nixpkgs.nixlore.dev>
References: <238357@nixpkgs.nixlore.dev> <238357.rc1240908487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238357#discussion_r1241825824
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/bootstrap-sources.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/bootstrap-sources.nix
> @@ -1,34 +1,77 @@
> [...]
> +  compilers that built them don't always produce exactly bit-for-bit
> +  deterministic results.
> +
> +  Since this archive contains no binaries and uses a format (NAR)
> +  specifically designed for bit-exact reproducibility, none of the
> +  requirements above apply to `minimal-bootstrap-sources`.
> +  */
> +  minimal-bootstrap-sources = make-minimal-bootstrap-sources.overrideAttrs(_: {

I tested this by making `bootstrapTools` depend on `minimal-bootstrap-tools` as shown below, and eval succeeded.  The build began, but obviously it won't complete.

```diff
diff --git a/pkgs/stdenv/linux/bootstrap-tools/default.nix b/pkgs/stdenv/linux/bootstrap-tools/default.nix
index 569f0c6f31e2..6aa8e6fbc6cf 100644
--- a/pkgs/stdenv/linux/bootstrap-tools/default.nix
+++ b/pkgs/stdenv/linux/bootstrap-tools/default.nix
@@ -3,7 +3,7 @@
 derivation ({
   name = "bootstrap-tools";

-  builder = bootstrapFiles.busybox;
+  builder = "/bin/sh";

   args = [ "ash" "-e" ./scripts/unpack-bootstrap-tools.sh ];

diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index 9cfe21e3640d..e475787287d6 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -55,6 +55,8 @@
 #     $ nix-tree --derivation $(nix-instantiate -A stdenv)
 { lib
 , localSystem, crossSystem, config, overlays, crossOverlays ? []
+, minimal-bootstrap-tools ?
+  (import ../../os-specific/linux/minimal-bootstrap/stage0-posix/bootstrap-sources.nix {}).minimal-bootstrap-sources

 , bootstrapFiles ?
   let table = {
@@ -92,7 +94,10 @@
     or (abort "unsupported libc for the pure Linux stdenv");
   files = archLookupTable.${localSystem.system} or (if getCompatibleTools != null then getCompatibleTools
     else (abort "unsupported platform for the pure Linux stdenv"));
-  in files
+  in {
+    bootstrapTools = minimal-bootstrap-tools;
+    busybox = null;
+  }
 }:

 assert crossSystem == localSystem;
```
