From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] gnvim: 0.3.0 -> 0.3.1
Date: Fri, 02 Dec 2022 10:44:54 +0000
Message-ID: <204082.patch.87a727696f61@nixpkgs.nixlore.dev>
In-Reply-To: <204082@nixpkgs.nixlore.dev>
References: <204082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204082/commits/87a727696f615e412557372691dda511ca31d095
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/gnvim/Cargo.lock   |  2 +-
 pkgs/applications/editors/neovim/gnvim/default.nix  |  6 ++----
 .../editors/neovim/gnvim/fix-cargo-lock.patch       | 13 -------------
 3 files changed, 3 insertions(+), 18 deletions(-)
 delete mode 100644 pkgs/applications/editors/neovim/gnvim/fix-cargo-lock.patch

diff --git a/pkgs/applications/editors/neovim/gnvim/Cargo.lock b/pkgs/applications/editors/neovim/gnvim/Cargo.lock
index ef3da44b6022..8b1a0a24364c 100644
--- a/pkgs/applications/editors/neovim/gnvim/Cargo.lock
+++ b/pkgs/applications/editors/neovim/gnvim/Cargo.lock
@@ -412,7 +412,7 @@ dependencies = [
 
 [[package]]
 name = "gnvim"
-version = "0.3.0"
+version = "0.3.1"
 dependencies = [
  "atty",
  "cfg-if",
diff --git a/pkgs/applications/editors/neovim/gnvim/default.nix b/pkgs/applications/editors/neovim/gnvim/default.nix
index 9cc373e86416..01248b287c51 100644
--- a/pkgs/applications/editors/neovim/gnvim/default.nix
+++ b/pkgs/applications/editors/neovim/gnvim/default.nix
@@ -2,13 +2,13 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "gnvim-unwrapped";
-  version = "0.3.0";
+  version = "0.3.1";
 
   src = fetchFromGitHub {
     owner = "vhakulinen";
     repo = "gnvim";
     rev = "v${version}";
-    hash = "sha256-736pb+GR2vWoVXfBVeIwAwPeH18c7ZuG1Cwp3ScaRfg=";
+    hash = "sha256-VyyHlyMW/9zYECobQwngFARQYqcoXmopyCHUwHolXfo=";
   };
 
   cargoLock.lockFile = ./Cargo.lock;
@@ -20,8 +20,6 @@ rustPlatform.buildRustPackage rec {
   ];
   buildInputs = [ glib gtk4 ];
 
-  patches = [./fix-cargo-lock.patch];
-
   # The default build script tries to get the version through Git, so we
   # replace it
   postPatch = ''
diff --git a/pkgs/applications/editors/neovim/gnvim/fix-cargo-lock.patch b/pkgs/applications/editors/neovim/gnvim/fix-cargo-lock.patch
deleted file mode 100644
index 6d09ce789955..000000000000
--- a/pkgs/applications/editors/neovim/gnvim/fix-cargo-lock.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/Cargo.lock b/Cargo.lock
-index 8eb9137..ef3da44 100644
---- a/Cargo.lock
-+++ b/Cargo.lock
-@@ -412,7 +412,7 @@ dependencies = [
- 
- [[package]]
- name = "gnvim"
--version = "0.3.0-dev"
-+version = "0.3.0"
- dependencies = [
-  "atty",
-  "cfg-if",
