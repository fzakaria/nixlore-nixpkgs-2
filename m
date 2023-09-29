From: "xrelkd" <46590321+xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/19] cargo-xbuild: migrate to by-name
Date: Fri, 29 Sep 2023 04:14:34 +0000
Message-ID: <257958.patch.2482bc8bc5d9@nixpkgs.nixlore.dev>
In-Reply-To: <257958@nixpkgs.nixlore.dev>
References: <257958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257958/commits/2482bc8bc5d9ae4520eed26e16d1280d4d9f4cd6
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-xbuild/package.nix      | 22 +++++++++++++++++++
 .../tools/rust/cargo-xbuild/default.nix       | 22 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 22 insertions(+), 23 deletions(-)
 create mode 100644 pkgs/by-name/ca/cargo-xbuild/package.nix
 delete mode 100644 pkgs/development/tools/rust/cargo-xbuild/default.nix

diff --git a/pkgs/by-name/ca/cargo-xbuild/package.nix b/pkgs/by-name/ca/cargo-xbuild/package.nix
new file mode 100644
index 000000000000..55911b7f8a62
--- /dev/null
+++ b/pkgs/by-name/ca/cargo-xbuild/package.nix
@@ -0,0 +1,22 @@
+{ lib, fetchFromGitHub, rustPlatform }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "cargo-xbuild";
+  version = "0.6.6";
+
+  src = fetchFromGitHub {
+    owner = "rust-osdev";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-29rCjmzxxIjR5nBN2J3xxP+r8NnPIJV90FkSQQEBbo4=";
+  };
+
+  cargoHash = "sha256-tyPhKWDSDNxQy+vpWNS5VP5D8TkUR7MJSAlG8wZsDy4=";
+
+  meta = with lib; {
+    description = "Automatically cross-compiles the sysroot crates core, compiler_builtins, and alloc";
+    homepage = "https://github.com/rust-osdev/cargo-xbuild";
+    license = with licenses; [ mit asl20 ];
+    maintainers = with maintainers; [ johntitor xrelkd ];
+  };
+}
diff --git a/pkgs/development/tools/rust/cargo-xbuild/default.nix b/pkgs/development/tools/rust/cargo-xbuild/default.nix
deleted file mode 100644
index 55911b7f8a62..000000000000
--- a/pkgs/development/tools/rust/cargo-xbuild/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{ lib, fetchFromGitHub, rustPlatform }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "cargo-xbuild";
-  version = "0.6.6";
-
-  src = fetchFromGitHub {
-    owner = "rust-osdev";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-29rCjmzxxIjR5nBN2J3xxP+r8NnPIJV90FkSQQEBbo4=";
-  };
-
-  cargoHash = "sha256-tyPhKWDSDNxQy+vpWNS5VP5D8TkUR7MJSAlG8wZsDy4=";
-
-  meta = with lib; {
-    description = "Automatically cross-compiles the sysroot crates core, compiler_builtins, and alloc";
-    homepage = "https://github.com/rust-osdev/cargo-xbuild";
-    license = with licenses; [ mit asl20 ];
-    maintainers = with maintainers; [ johntitor xrelkd ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 08eb9b2974a9..989db9a98447 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17355,7 +17355,6 @@ with pkgs;
   };
   cargo-wipe = callPackage ../development/tools/rust/cargo-wipe { };
   cargo-workspaces = callPackage ../development/tools/rust/cargo-workspaces { };
-  cargo-xbuild = callPackage ../development/tools/rust/cargo-xbuild { };
   cargo-generate = callPackage ../development/tools/rust/cargo-generate { };
   cargo-bootimage = callPackage ../development/tools/rust/bootimage { };
 
