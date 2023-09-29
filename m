From: "xrelkd" <46590321+xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/19] boringtun: migrate to by-name
Date: Fri, 29 Sep 2023 04:14:28 +0000
Message-ID: <257958.patch.2d6d8823a4ed@nixpkgs.nixlore.dev>
In-Reply-To: <257958@nixpkgs.nixlore.dev>
References: <257958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257958/commits/2d6d8823a4ed8196ba40053c59c20c9ecf4ddea7
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boringtun/package.nix       | 28 +++++++++++++++++++++
 pkgs/tools/networking/boringtun/default.nix | 28 ---------------------
 pkgs/top-level/all-packages.nix             |  2 --
 3 files changed, 28 insertions(+), 30 deletions(-)
 create mode 100644 pkgs/by-name/bo/boringtun/package.nix
 delete mode 100644 pkgs/tools/networking/boringtun/default.nix

diff --git a/pkgs/by-name/bo/boringtun/package.nix b/pkgs/by-name/bo/boringtun/package.nix
new file mode 100644
index 000000000000..8d3f17268bc1
--- /dev/null
+++ b/pkgs/by-name/bo/boringtun/package.nix
@@ -0,0 +1,28 @@
+{ lib, stdenv, fetchFromGitHub, rustPlatform, darwin }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "boringtun";
+  version = "0.5.2";
+
+  src = fetchFromGitHub {
+    owner = "cloudflare";
+    repo = pname;
+    rev = "boringtun-cli-${version}";
+    sha256 = "sha256-PY7yqBNR4CYh8Y/vk4TYxxJnnv0eig8sjXp4dR4CX04=";
+  };
+
+  cargoSha256 = "sha256-WFKlfuZGVU5KA57ZYjsIrIwE4B5TeaU5IKt9BNEnWyY=";
+
+  buildInputs = lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Security;
+
+  # Testing this project requires sudo, Docker and network access, etc.
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Userspace WireGuard® implementation in Rust";
+    homepage = "https://github.com/cloudflare/boringtun";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ xrelkd marsam ];
+    platforms = platforms.linux ++ platforms.darwin;
+  };
+}
diff --git a/pkgs/tools/networking/boringtun/default.nix b/pkgs/tools/networking/boringtun/default.nix
deleted file mode 100644
index 8d3f17268bc1..000000000000
--- a/pkgs/tools/networking/boringtun/default.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, rustPlatform, darwin }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "boringtun";
-  version = "0.5.2";
-
-  src = fetchFromGitHub {
-    owner = "cloudflare";
-    repo = pname;
-    rev = "boringtun-cli-${version}";
-    sha256 = "sha256-PY7yqBNR4CYh8Y/vk4TYxxJnnv0eig8sjXp4dR4CX04=";
-  };
-
-  cargoSha256 = "sha256-WFKlfuZGVU5KA57ZYjsIrIwE4B5TeaU5IKt9BNEnWyY=";
-
-  buildInputs = lib.optional stdenv.isDarwin darwin.apple_sdk.frameworks.Security;
-
-  # Testing this project requires sudo, Docker and network access, etc.
-  doCheck = false;
-
-  meta = with lib; {
-    description = "Userspace WireGuard® implementation in Rust";
-    homepage = "https://github.com/cloudflare/boringtun";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ xrelkd marsam ];
-    platforms = platforms.linux ++ platforms.darwin;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6503488665fb..aa9a5f98b05d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4419,8 +4419,6 @@ with pkgs;
 
   borg-sans-mono = callPackage ../data/fonts/borg-sans-mono { };
 
-  boringtun = callPackage ../tools/networking/boringtun { };
-
   book-summary = callPackage ../tools/text/book-summary { };
 
   bookstack = callPackage ../servers/web-apps/bookstack { };
