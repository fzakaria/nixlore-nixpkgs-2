From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] liblxi: add darwin support
Date: Wed, 24 May 2023 20:13:41 +0000
Message-ID: <233875.patch.a0d9c89bba10@nixpkgs.nixlore.dev>
In-Reply-To: <233875@nixpkgs.nixlore.dev>
References: <233875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233875/commits/a0d9c89bba103ff1ed9816120f7a80245c95275d
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/liblxi/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/liblxi/default.nix b/pkgs/development/libraries/liblxi/default.nix
index 4e8b92fe66ae..8531c8ea7c4c 100644
--- a/pkgs/development/libraries/liblxi/default.nix
+++ b/pkgs/development/libraries/liblxi/default.nix
@@ -11,12 +11,17 @@ stdenv.mkDerivation rec {
     owner = "lxi-tools";
     repo = "liblxi";
     rev = "v${version}";
-    sha256 = "sha256-jS0huNkbyKrsJ3NkenrYtjkzLakOsTJpwlgSo98ribE=";
+    hash = "sha256-jS0huNkbyKrsJ3NkenrYtjkzLakOsTJpwlgSo98ribE=";
   };
 
   nativeBuildInputs = [ meson ninja cmake pkg-config rpcsvc-proto ];
 
-  buildInputs = [ libtirpc avahi libxml2 ];
+  buildInputs = lib.optionals (!stdenv.isDarwin) [
+    libtirpc
+    avahi
+  ] ++ [
+    libxml2
+  ];
 
   meta = with lib; {
     description = "Library for communicating with LXI compatible instruments";
@@ -28,7 +33,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://lxi-tools.github.io/";
     license = licenses.bsd3;
-    platforms = platforms.linux;
+    platforms = platforms.unix;
     maintainers = [ maintainers.vq ];
   };
 }
