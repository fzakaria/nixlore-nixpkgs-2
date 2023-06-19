From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] leftwm: 0.4.1 -> 0.4.2
Date: Mon, 19 Jun 2023 17:22:18 +0000
Message-ID: <238626.patch.99ad2409dd7c@nixpkgs.nixlore.dev>
In-Reply-To: <238626@nixpkgs.nixlore.dev>
References: <238626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238626/commits/99ad2409dd7c4e09bd371e2688679518b315e069
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../leftwm/0001-patch-version.patch           | 22 -------------------
 .../window-managers/leftwm/default.nix        | 10 +++------
 2 files changed, 3 insertions(+), 29 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/leftwm/0001-patch-version.patch

diff --git a/pkgs/applications/window-managers/leftwm/0001-patch-version.patch b/pkgs/applications/window-managers/leftwm/0001-patch-version.patch
deleted file mode 100644
index 8c28f0c22abe..000000000000
--- a/pkgs/applications/window-managers/leftwm/0001-patch-version.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/Cargo.lock b/Cargo.lock
-index ac3125a..c02b11d 100644
---- a/Cargo.lock
-+++ b/Cargo.lock
-@@ -431,7 +431,7 @@ dependencies = [
- 
- [[package]]
- name = "leftwm"
--version = "0.4.0"
-+version = "0.4.1"
- dependencies = [
-  "anyhow",
-  "clap",
-@@ -467,7 +467,7 @@ dependencies = [
- 
- [[package]]
- name = "leftwm-core"
--version = "0.4.0"
-+version = "0.4.1"
- dependencies = [
-  "dirs-next",
-  "futures",
diff --git a/pkgs/applications/window-managers/leftwm/default.nix b/pkgs/applications/window-managers/leftwm/default.nix
index d12180148d1c..4e79f073fe79 100644
--- a/pkgs/applications/window-managers/leftwm/default.nix
+++ b/pkgs/applications/window-managers/leftwm/default.nix
@@ -6,20 +6,16 @@ in
 
 rustPlatform.buildRustPackage rec {
   pname = "leftwm";
-  version = "0.4.1";
+  version = "0.4.2";
 
   src = fetchFromGitHub {
     owner = "leftwm";
     repo = "leftwm";
     rev = version;
-    sha256 = "sha256-ZAlX8Vu4JAwQlwBOHT435Bz3g3qqK5ePm9v0cDqP8Q4=";
+    sha256 = "sha256-SjEp0gQHwq3Omhx/EPnyLeQJ50Ov0rHDxmYVWBwIDBs=";
   };
 
-  cargoSha256 = "sha256-nn/P9ZZNf1Zts4JiJ2kXWAAG/HT1GnlYHXcPijYiBlU=";
-
-  cargoPatches = [
-    ./0001-patch-version.patch
-  ];
+  cargoSha256 = "sha256-kdGqnfzO+Ev9QeZcZqISPTehEXZzCWT5S8p6JbTBreE=";
 
   buildInputs = rpathLibs;
 
