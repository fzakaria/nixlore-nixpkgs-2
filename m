From: "Juan Ibiapina" <juanibiapina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ruby: refactor move patches related code into one file
Date: Fri, 28 Oct 2022 10:15:14 +0000
Message-ID: <198249.patch.143f6304ad6b@nixpkgs.nixlore.dev>
In-Reply-To: <198249@nixpkgs.nixlore.dev>
References: <198249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198249/commits/143f6304ad6b9429db4d5fc6feb8719dab4bff8e
X-GitHub-Login: juanibiapina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/default.nix       | 3 +--
 pkgs/development/interpreters/ruby/patchsets.nix     | 8 +++++++-
 pkgs/development/interpreters/ruby/rvm-patchsets.nix | 8 --------
 3 files changed, 8 insertions(+), 11 deletions(-)
 delete mode 100644 pkgs/development/interpreters/ruby/rvm-patchsets.nix

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index f3eec8ffc255..a5f9334878e6 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -11,7 +11,6 @@ let
   op = lib.optional;
   ops = lib.optionals;
   opString = lib.optionalString;
-  patchSet = import ./rvm-patchsets.nix { inherit fetchFromGitHub; };
   config = import ./config.nix { inherit fetchFromSavannah; };
   rubygems = import ./rubygems { inherit stdenv lib fetchurl; };
 
@@ -93,7 +92,7 @@ let
         patches =
           (ops useRailsExpress
             (import ./patchsets.nix {
-              inherit patchSet;
+              inherit fetchFromGitHub;
               version = ver.majMin;
             })
           )
diff --git a/pkgs/development/interpreters/ruby/patchsets.nix b/pkgs/development/interpreters/ruby/patchsets.nix
index 8dd6530a9fbb..01a45982c640 100644
--- a/pkgs/development/interpreters/ruby/patchsets.nix
+++ b/pkgs/development/interpreters/ruby/patchsets.nix
@@ -1,6 +1,12 @@
-{ patchSet, version }:
+{ version, fetchFromGitHub }:
 
 let
+  patchSet = fetchFromGitHub {
+    owner  = "skaes";
+    repo   = "rvm-patchsets";
+    rev    = "a6429bb1a7fb9b5798c22f43338739a6c192b42d";
+    sha256 = "sha256-NpSa+uGQA1rfHNcLzPNTK65J+Wk9ZlzhHFePDA4uuo0=";
+  };
   directory = "${patchSet}/patches/ruby/${version}/head/railsexpress";
   files = builtins.attrNames (builtins.readDir directory);
   patches = map (file: "${directory}/${file}") files;
diff --git a/pkgs/development/interpreters/ruby/rvm-patchsets.nix b/pkgs/development/interpreters/ruby/rvm-patchsets.nix
deleted file mode 100644
index 51c0a9a7dfb3..000000000000
--- a/pkgs/development/interpreters/ruby/rvm-patchsets.nix
+++ /dev/null
@@ -1,8 +0,0 @@
-{ fetchFromGitHub }:
-
-fetchFromGitHub {
-  owner  = "skaes";
-  repo   = "rvm-patchsets";
-  rev    = "a6429bb1a7fb9b5798c22f43338739a6c192b42d";
-  sha256 = "sha256-NpSa+uGQA1rfHNcLzPNTK65J+Wk9ZlzhHFePDA4uuo0=";
-}
