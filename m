From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rivercarro: move runtime inputs to buildInputs
Date: Fri, 10 Feb 2023 20:04:14 +0000
Message-ID: <215719.patch.8986223e0901@nixpkgs.nixlore.dev>
In-Reply-To: <215719@nixpkgs.nixlore.dev>
References: <215719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215719/commits/8986223e0901871c6d699d16eb316820efa31f01
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/rivercarro/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/rivercarro/default.nix b/pkgs/applications/misc/rivercarro/default.nix
index bfed51a4514a..ed7fe67ca6f1 100644
--- a/pkgs/applications/misc/rivercarro/default.nix
+++ b/pkgs/applications/misc/rivercarro/default.nix
@@ -22,12 +22,15 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
-    river
-    wayland
     wayland-protocols
     zig
   ];
 
+  buildInputs = [
+    river
+    wayland
+  ];
+
   dontConfigure = true;
 
   preBuild = ''
@@ -48,4 +51,3 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [ kraem ];
   };
 }
-
