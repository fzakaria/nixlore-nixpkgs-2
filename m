From: "Yueh-Shun Li" <44064051+ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libtiff: move libdeflate into propagatedBuildInputs
Date: Wed, 22 Mar 2023 10:36:51 +0000
Message-ID: <222518.patch.6a60f11bfa4a@nixpkgs.nixlore.dev>
In-Reply-To: <222518@nixpkgs.nixlore.dev>
References: <222518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222518/commits/6a60f11bfa4a20a5487b90cd3cce3a43274c8e68
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libtiff/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libtiff/default.nix b/pkgs/development/libraries/libtiff/default.nix
index 01ea37f3dc5b..06dc76d92328 100644
--- a/pkgs/development/libraries/libtiff/default.nix
+++ b/pkgs/development/libraries/libtiff/default.nix
@@ -87,13 +87,12 @@ stdenv.mkDerivation rec {
 
   # TODO: opengl support (bogus configure detection)
   propagatedBuildInputs = [
+    libdeflate
     libjpeg
     xz
     zlib
   ];
 
-  buildInputs = [ libdeflate ];
-
   enableParallelBuilding = true;
 
   doCheck = true;
