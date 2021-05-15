From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arc_unpacker: fix build
Date: Sat, 15 May 2021 15:40:40 +0000
Message-ID: <123091.c841681592@nixpkgs.nixlore.dev>
In-Reply-To: <123091@nixpkgs.nixlore.dev>
References: <123091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123091#issuecomment-841681592
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Could you also apply the following to fix the Darwin build too?
```diff
diff --git a/pkgs/tools/archivers/arc_unpacker/default.nix b/pkgs/tools/archivers/arc_unpacker/default.nix
index c6259cf11b0..7e2ee60a156 100644
--- a/pkgs/tools/archivers/arc_unpacker/default.nix
+++ b/pkgs/tools/archivers/arc_unpacker/default.nix
@@ -1,5 +1,17 @@
-{ lib, stdenv, fetchFromGitHub, cmake, makeWrapper, boost, libpng, libjpeg, zlib
-, openssl, libwebp, catch }:
+{ lib
+, stdenv
+, fetchFromGitHub
+, cmake
+, makeWrapper
+, boost
+, libiconv
+, libjpeg
+, libpng
+, libwebp
+, openssl
+, zlib
+, catch
+}:
 
 stdenv.mkDerivation rec {
   pname = "arc_unpacker-unstable";
@@ -16,7 +28,8 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ cmake makeWrapper catch ];
-  buildInputs = [ boost libpng libjpeg zlib openssl libwebp ];
+  buildInputs = [ boost libpng libjpeg zlib openssl libwebp ]
+    ++ lib.optionals stdenv.isDarwin [ libiconv ];
 
   patches = [
     # Add a missing `<stdexcept>` import that caused the build to fail.
```
