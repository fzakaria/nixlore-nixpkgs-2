From: "Jan Stranik" <jan@stranik.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] libcoro: update source to proper upstream
Date: Wed, 05 Oct 2022 23:42:37 +0000
Message-ID: <194669.patch.add991d237b1@nixpkgs.nixlore.dev>
In-Reply-To: <194669@nixpkgs.nixlore.dev>
References: <194669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194669/commits/add991d237b174840a898f1fc5dfc6afb17dde07
X-GitHub-Login: jstranik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libcoro/default.nix | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/libcoro/default.nix b/pkgs/development/libraries/libcoro/default.nix
index 515676fc3ed9..024bf4118ac1 100644
--- a/pkgs/development/libraries/libcoro/default.nix
+++ b/pkgs/development/libraries/libcoro/default.nix
@@ -8,16 +8,14 @@
 
 stdenv.mkDerivation rec {
   pname = "libcoro";
-  version = "0.5";
+  version = "0.6";
 
   src = fetchFromGitHub {
-    owner = "jstranik";
+    owner = "jbaldwin";
     repo = "libcoro";
-    rev = "459692cad0bd4814e2bc655f39d406897af07a4a";
-    sha256 = "sha256-tZRCRKG8J9Ngk5x0d1eydziBW32HwmI8GIQRIzckL7Q=";
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-hSu7ymY5ASyI7s1MRJ2SJPd8ZhaZO0KFKPXHZBnEyXc=";
     fetchSubmodules = true;
-    # url = "https://github.com/jbaldwin/libcoro.git";
-    # rev = "main";
   };
 
   outputs = [ "out" "dev" ];
@@ -25,15 +23,11 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake ];
 
   propagatedBuildInputs = [ c-ares openssl.dev tl-expected ];
-  #buildInputs = [ openssl.dev ];
-  #patches = [ ./cmake_install.patch ];
-  #patchFlags = [ "-p2" ];
 
   meta = with lib; {
     homepage = "https://github.com/jbaldwin/libcoro";
     description = "A C++20 coroutine library";
     license = licenses.asl20;
-    platforms = platforms.all;
     maintainers = with maintainers; [ jstranik ];
   };
 }
