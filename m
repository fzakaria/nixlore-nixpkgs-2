From: "xrelkd" <46590321+xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/19] joshuto: migrate to by-name
Date: Fri, 29 Sep 2023 04:14:18 +0000
Message-ID: <257958.patch.96658b2c7fd7@nixpkgs.nixlore.dev>
In-Reply-To: <257958@nixpkgs.nixlore.dev>
References: <257958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257958/commits/96658b2c7fd7d32cf65a41cebc20b2c5c3c4faba
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../file-managers/joshuto/default.nix         | 28 -------------------
 pkgs/by-name/jo/joshuto/package.nix           | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 28 insertions(+), 30 deletions(-)
 delete mode 100644 pkgs/applications/file-managers/joshuto/default.nix
 create mode 100644 pkgs/by-name/jo/joshuto/package.nix

diff --git a/pkgs/applications/file-managers/joshuto/default.nix b/pkgs/applications/file-managers/joshuto/default.nix
deleted file mode 100644
index 937991ede40b..000000000000
--- a/pkgs/applications/file-managers/joshuto/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib, rustPlatform, fetchFromGitHub, stdenv, darwin }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "joshuto";
-  version = "0.9.5";
-
-  src = fetchFromGitHub {
-    owner = "kamiyaa";
-    repo = "joshuto";
-    rev = "v${version}";
-    hash = "sha256-b13CLfWidqfYhHC9wY84kd3elsjWGxBMGr5GXHzUhfs=";
-  };
-
-  cargoHash = "sha256-gMX8hvt20V4XUd0nnXGA4fyOUfB7ZY1eeme9HgYopL0=";
-
-  buildInputs = lib.optionals stdenv.isDarwin [
-    darwin.apple_sdk.frameworks.Foundation
-  ];
-
-  meta = with lib; {
-    description = "Ranger-like terminal file manager written in Rust";
-    homepage = "https://github.com/kamiyaa/joshuto";
-    changelog = "https://github.com/kamiyaa/joshuto/releases/tag/${src.rev}";
-    license = licenses.lgpl3Only;
-    maintainers = with maintainers; [ figsoda totoroot xrelkd ];
-    mainProgram = "joshuto";
-  };
-}
diff --git a/pkgs/by-name/jo/joshuto/package.nix b/pkgs/by-name/jo/joshuto/package.nix
new file mode 100644
index 000000000000..937991ede40b
--- /dev/null
+++ b/pkgs/by-name/jo/joshuto/package.nix
@@ -0,0 +1,28 @@
+{ lib, rustPlatform, fetchFromGitHub, stdenv, darwin }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "joshuto";
+  version = "0.9.5";
+
+  src = fetchFromGitHub {
+    owner = "kamiyaa";
+    repo = "joshuto";
+    rev = "v${version}";
+    hash = "sha256-b13CLfWidqfYhHC9wY84kd3elsjWGxBMGr5GXHzUhfs=";
+  };
+
+  cargoHash = "sha256-gMX8hvt20V4XUd0nnXGA4fyOUfB7ZY1eeme9HgYopL0=";
+
+  buildInputs = lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.Foundation
+  ];
+
+  meta = with lib; {
+    description = "Ranger-like terminal file manager written in Rust";
+    homepage = "https://github.com/kamiyaa/joshuto";
+    changelog = "https://github.com/kamiyaa/joshuto/releases/tag/${src.rev}";
+    license = licenses.lgpl3Only;
+    maintainers = with maintainers; [ figsoda totoroot xrelkd ];
+    mainProgram = "joshuto";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a4bd4110d378..b93be118a0d4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2909,8 +2909,6 @@ with pkgs;
 
   felix-fm = callPackage ../applications/file-managers/felix-fm { };
 
-  joshuto = callPackage ../applications/file-managers/joshuto { };
-
   krusader = libsForQt5.callPackage ../applications/file-managers/krusader { };
 
   lesscpy = callPackage ../development/compilers/lesscpy { };
