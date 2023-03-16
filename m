From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpdPackages.mod_tile: Update and use cmake to build mod_tile.so and renderd
Date: Thu, 16 Mar 2023 09:03:41 +0000
Message-ID: <221357.rc1138326529@nixpkgs.nixlore.dev>
In-Reply-To: <221357.patch.40fa259b7e34@nixpkgs.nixlore.dev>
References: <221357@nixpkgs.nixlore.dev> <221357.patch.40fa259b7e34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221357#discussion_r1138326529
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-modules/mod_tile/default.nix b/pkgs/servers/http/apache-modules/mod_tile/default.nix
> @@ -1,77 +1,68 @@
> [...]
> +  postPatch = ''
> +    sed -i "s|\''${HTTPD_MODULES_DIR}|$out/modules|" CMakeLists.txt
>    '';
>  
> +  # Although glib is detected in the configure phase, due to nix derivation
> +  # output splitting, there are header files that are in glib's `out` output and
> +  # not in the `dev` output.
> +  NIX_CFLAGS_COMPILE = "-I${glib.out}/lib/glib-2.0/include";

`glib` detection should still Just Work in `cmake`. It fails because `pkg-config` tool that `cmake` usually uses was not available. The following seems to fix the build for me:

```diff
--- a/pkgs/servers/http/apache-modules/mod_tile/default.nix
+++ b/pkgs/servers/http/apache-modules/mod_tile/default.nix
@@ -15,6 +15,7 @@
 , iniparser
 , libmemcached
 , mapnik
+, pkg-config
 }:

 stdenv.mkDerivation rec {
@@ -30,6 +31,7 @@ stdenv.mkDerivation rec {

   nativeBuildInputs = [
     cmake
+    pkg-config
   ];

   buildInputs = [
@@ -55,7 +57,7 @@ stdenv.mkDerivation rec {
   # Although glib is detected in the configure phase, due to nix derivation
   # output splitting, there are header files that are in glib's `out` output and
   # not in the `dev` output.
-  NIX_CFLAGS_COMPILE = "-I${glib.out}/lib/glib-2.0/include";
+  #NIX_CFLAGS_COMPILE = "-I${glib.out}/lib/glib-2.0/include";
   enableParallelBuilding = true;

   # We need to either disable the `render_speedtest` and `download_tile` tests
```
