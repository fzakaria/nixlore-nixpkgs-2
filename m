From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovide: 0.10.0 -> 0.10.1
Date: Mon, 15 Aug 2022 12:39:42 +0000
Message-ID: <186796.patch.27e6c7477b40@nixpkgs.nixlore.dev>
In-Reply-To: <186796@nixpkgs.nixlore.dev>
References: <186796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186796/commits/27e6c7477b4069023c00518cb939dbfd5d7edfeb
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/neovim/neovide/Cargo.lock.patch         | 13 -------------
 .../applications/editors/neovim/neovide/default.nix | 10 +++-------
 2 files changed, 3 insertions(+), 20 deletions(-)
 delete mode 100644 pkgs/applications/editors/neovim/neovide/Cargo.lock.patch

diff --git a/pkgs/applications/editors/neovim/neovide/Cargo.lock.patch b/pkgs/applications/editors/neovim/neovide/Cargo.lock.patch
deleted file mode 100644
index ebf56a64e4a1..000000000000
--- a/pkgs/applications/editors/neovim/neovide/Cargo.lock.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/Cargo.lock b/Cargo.lock
-index f86b4b4..befc2bf 100644
---- a/Cargo.lock
-+++ b/Cargo.lock
-@@ -1326,7 +1326,7 @@ checksum = "e1bcdd74c20ad5d95aacd60ef9ba40fdf77f767051040541df557b7a9b2a2121"
- 
- [[package]]
- name = "neovide"
--version = "0.9.0"
-+version = "0.10.0"
- dependencies = [
-  "async-trait",
-  "cfg-if 1.0.0",
diff --git a/pkgs/applications/editors/neovim/neovide/default.nix b/pkgs/applications/editors/neovim/neovide/default.nix
index f74fcc937c1f..d806e6e7d56e 100644
--- a/pkgs/applications/editors/neovim/neovide/default.nix
+++ b/pkgs/applications/editors/neovim/neovide/default.nix
@@ -25,20 +25,16 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "neovide";
-  version = "0.10.0";
+  version = "0.10.1";
 
   src = fetchFromGitHub {
     owner = "Kethku";
     repo = "neovide";
     rev = version;
-    sha256 = "sha256-4oZJZd5Allh9Wc7YOvW9sF+38Sm15dL03TJZkHTbXXc=";
-    postFetch = ''
-      cd $out
-      patch -p1 -i ${./Cargo.lock.patch}
-    '';
+    sha256 = "sha256-PViSiK6+H79MLIOFe26cNqUZ6gZdqDC/S+ksTrbOm54=";
   };
 
-  cargoSha256 = "sha256-E1Wp5tPVK+5WIQ+3OrzY3W9Vfy57DHgNccKtIp/vUy8=";
+  cargoSha256 = "sha256-GvueDUY4Hzfih/MyEfhdz/QNVd9atTC8SCF+PyuJJic=";
 
   SKIA_SOURCE_DIR =
     let
