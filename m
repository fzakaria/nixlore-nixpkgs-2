From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pihole-ftl: init at 5.8.1
Date: Tue, 18 May 2021 17:27:00 +0000
Message-ID: <108055.rc634604422@nixpkgs.nixlore.dev>
In-Reply-To: <108055.rc633968596@nixpkgs.nixlore.dev>
References: <108055@nixpkgs.nixlore.dev> <108055.rc633968596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108055#discussion_r634604422
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pihole-ftl/default.nix b/pkgs/tools/networking/pihole-ftl/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +, nettle
> +, readline
> +, stdenv
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "pihole-ftl";
> +  version = "5.7";

I was thinking it would be the `format` hardening, but it wasn't. Here's the diff I applied for this:

```diff
diff --git a/pkgs/tools/networking/pihole-ftl/default.nix b/pkgs/tools/networking/pihole-ftl/default.nix
index da109e2181a..7a969fa3272 100644
--- a/pkgs/tools/networking/pihole-ftl/default.nix
+++ b/pkgs/tools/networking/pihole-ftl/default.nix
@@ -23,10 +23,14 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ gmp libidn nettle readline ];
 
+  CFLAGS = [
+    # Upstream converts from enum to const enum
+    "-Wno-error=enum-conversion"
+  ];
+
   postPatch = ''
     substituteInPlace src/CMakeLists.txt \
-      --replace "CMAKE_STATIC_LIBRARY_SUFFIX" "CMAKE_SHARED_LIBRARY_SUFFIX" \
-      --replace "EXTRAWARN \"-Werror -Waddress" "EXTRAWARN \"-Waddress"
+      --replace "CMAKE_STATIC_LIBRARY_SUFFIX" "CMAKE_SHARED_LIBRARY_SUFFIX"
 
     substituteInPlace src/version.h.in \
       --replace "@GIT_VERSION@" "v${version}" \
```
