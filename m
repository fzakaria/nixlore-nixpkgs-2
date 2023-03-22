From: "Yueh-Shun Li" <44064051+ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] libtiff: adjust expression format (propagatedBuildInputs part)
Date: Wed, 22 Mar 2023 10:36:50 +0000
Message-ID: <222518.patch.878a3ff9c6ce@nixpkgs.nixlore.dev>
In-Reply-To: <222518@nixpkgs.nixlore.dev>
References: <222518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222518/commits/878a3ff9c6ce183e29c0a9f66c44707b3d54d6c5
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libtiff/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libtiff/default.nix b/pkgs/development/libraries/libtiff/default.nix
index 95a24f091e7a..01ea37f3dc5b 100644
--- a/pkgs/development/libraries/libtiff/default.nix
+++ b/pkgs/development/libraries/libtiff/default.nix
@@ -85,7 +85,12 @@ stdenv.mkDerivation rec {
   # sure cross-compilation works first!
   nativeBuildInputs = [ autoreconfHook pkg-config sphinx ];
 
-  propagatedBuildInputs = [ libjpeg xz zlib ]; #TODO: opengl support (bogus configure detection)
+  # TODO: opengl support (bogus configure detection)
+  propagatedBuildInputs = [
+    libjpeg
+    xz
+    zlib
+  ];
 
   buildInputs = [ libdeflate ];
 
