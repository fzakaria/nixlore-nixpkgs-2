From: "Sridhar Ratnakumar" <srid@srid.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] devour-flake: init at 2
Date: Thu, 20 Jul 2023 12:49:46 +0000
Message-ID: <244487.patch.5950a71f6230@nixpkgs.nixlore.dev>
In-Reply-To: <244487@nixpkgs.nixlore.dev>
References: <244487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244487/commits/5950a71f62302fb8fa63ae53ae139f50cdff0e11
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/nix/devour-flake/default.nix | 27 +++++++++++++++++++++++++
 pkgs/tools/nix/nixci/default.nix        | 13 +++---------
 pkgs/top-level/all-packages.nix         |  2 ++
 3 files changed, 32 insertions(+), 10 deletions(-)
 create mode 100644 pkgs/tools/nix/devour-flake/default.nix

diff --git a/pkgs/tools/nix/devour-flake/default.nix b/pkgs/tools/nix/devour-flake/default.nix
new file mode 100644
index 000000000000..a42483653550
--- /dev/null
+++ b/pkgs/tools/nix/devour-flake/default.nix
@@ -0,0 +1,27 @@
+{ writeShellApplication
+, fetchFromGitHub
+, nix
+}:
+
+let
+  devour-flake = fetchFromGitHub {
+    owner = "srid";
+    repo = "devour-flake";
+    rev = "v2";
+    hash = "sha256-CZedJtbZlWAbv/b/aYgOEFd9vcTBn/oJNI3p29UitLk=";
+  };
+in
+writeShellApplication {
+  name = "devour-flake";
+  runtimeInputs = [ nix ];
+  text = ''
+    FLAKE="$1"
+    shift 1 || true
+
+    nix build ${devour-flake}#default \
+      "$@" \
+      -L --no-link --print-out-paths \
+      --override-input flake "$FLAKE" \
+      | xargs cat
+  '';
+}
diff --git a/pkgs/tools/nix/nixci/default.nix b/pkgs/tools/nix/nixci/default.nix
index b565db5c1982..0d881d6976ed 100644
--- a/pkgs/tools/nix/nixci/default.nix
+++ b/pkgs/tools/nix/nixci/default.nix
@@ -1,21 +1,14 @@
 { lib, stdenv
 , rustPlatform
 , fetchCrate
-, fetchFromGitHub
 , libiconv
 , openssl
 , pkg-config
 , Security
+, devour-flake
 }:
 
-let
-  devour-flake = fetchFromGitHub {
-    owner = "srid";
-    repo = "devour-flake";
-    rev = "v2";
-    sha256 = "sha256-CZedJtbZlWAbv/b/aYgOEFd9vcTBn/oJNI3p29UitLk=";
-  };
-in rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage rec {
   pname = "nixci";
   version = "0.1.3";
 
@@ -33,7 +26,7 @@ in rustPlatform.buildRustPackage rec {
 
   # The rust program expects an environment (at build time) that points to the
   # devour-flake executable.
-  DEVOUR_FLAKE = lib.getExe (callPackage devour-flake { });
+  DEVOUR_FLAKE = lib.getExe devour-flake;
 
   meta = with lib; {
     description = "Define and build CI for Nix projects anywhere";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cd7f3c872c7e..58a75c383b11 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -565,6 +565,8 @@ with pkgs;
 
   dec-decode = callPackage ../development/tools/dec-decode { };
 
+  devour-flake = callPackage ../tools/nix/devour-flake { };
+
   dnf5 = callPackage ../tools/package-management/dnf5 { };
 
   dsq = callPackage ../tools/misc/dsq { };
