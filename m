From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rivercarro: 0.1.4 -> 0.2.1
Date: Fri, 10 Feb 2023 20:04:13 +0000
Message-ID: <215719.patch.326d69c1b419@nixpkgs.nixlore.dev>
In-Reply-To: <215719@nixpkgs.nixlore.dev>
References: <215719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215719/commits/326d69c1b41909ee8b90b0993df13709cb1b7932
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/rivercarro/default.nix | 8 +++++---
 pkgs/top-level/all-packages.nix               | 2 +-
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/rivercarro/default.nix b/pkgs/applications/misc/rivercarro/default.nix
index 0074a923f417..bfed51a4514a 100644
--- a/pkgs/applications/misc/rivercarro/default.nix
+++ b/pkgs/applications/misc/rivercarro/default.nix
@@ -4,25 +4,27 @@
 , zig
 , river
 , wayland
+, wayland-protocols
 , pkg-config
 }:
 
 stdenv.mkDerivation rec {
   pname = "rivercarro";
-  version = "0.1.4";
+  version = "0.2.1";
 
   src = fetchFromSourcehut {
     owner = "~novakane";
     repo = pname;
     fetchSubmodules = true;
-    rev = "v${version}";
-    sha256 = "sha256-eATbbwIt5ytEVLPodyq9vFF9Rs5S1xShpvNYQnfwdV4=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-lI1xU7Qw4+XmFLnFxVZvrAPMZs0SNStbcUPBqSYUBak=";
   };
 
   nativeBuildInputs = [
     pkg-config
     river
     wayland
+    wayland-protocols
     zig
   ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 363a3c78f948..4673ff655666 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5438,7 +5438,7 @@ with pkgs;
   river = callPackage ../applications/window-managers/river { };
 
   rivercarro = callPackage ../applications/misc/rivercarro {
-    zig = zig_0_9;
+    zig = zig_0_10;
   };
 
   rmapi = callPackage ../applications/misc/remarkable/rmapi { };
