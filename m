From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: use fetchFromGitHub when possible
Date: Tue, 11 May 2021 13:31:36 +0000
Message-ID: <122582.patch.6afc169f20fd@nixpkgs.nixlore.dev>
In-Reply-To: <122582@nixpkgs.nixlore.dev>
References: <122582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122582/commits/6afc169f20fdc61f119cc518fda0d6c31a846476
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/dokuwiki.nix              |  8 +++++---
 nixos/tests/redmine.nix               |  8 +++++---
 pkgs/games/stockfish/default.nix      | 10 ++++++----
 pkgs/servers/matterbridge/default.nix | 10 ++++++----
 pkgs/tools/misc/txt2man/default.nix   | 10 ++++++----
 5 files changed, 28 insertions(+), 18 deletions(-)

diff --git a/nixos/tests/dokuwiki.nix b/nixos/tests/dokuwiki.nix
index 2664e1500ea4..e5d9d2afaa0e 100644
--- a/nixos/tests/dokuwiki.nix
+++ b/nixos/tests/dokuwiki.nix
@@ -4,9 +4,11 @@ let
   template-bootstrap3 = pkgs.stdenv.mkDerivation {
     name = "bootstrap3";
     # Download the theme from the dokuwiki site
-    src = pkgs.fetchurl {
-      url = "https://github.com/giterlizzi/dokuwiki-template-bootstrap3/archive/v2019-05-22.zip";
-      sha256 = "4de5ff31d54dd61bbccaf092c9e74c1af3a4c53e07aa59f60457a8f00cfb23a6";
+    src = pkgs.fetchFromGitHub {
+      owner = "giterlizzi";
+      repo = "dokuwiki-template-bootstrap3";
+      rev = "v2019-05-22";
+      sha256 = "WOaWTZ+vHcg72d1AQ6yxsO5Am5MapuaBNYjy8N1pV9M=";
     };
     # We need unzip to build this package
     nativeBuildInputs = [ pkgs.unzip ];
diff --git a/nixos/tests/redmine.nix b/nixos/tests/redmine.nix
index 3866a1f528c0..446ef38cffc3 100644
--- a/nixos/tests/redmine.nix
+++ b/nixos/tests/redmine.nix
@@ -15,9 +15,11 @@ let
         package = pkgs.redmine;
         database.type = type;
         plugins = {
-          redmine_env_auth = pkgs.fetchurl {
-            url = "https://github.com/Intera/redmine_env_auth/archive/0.7.zip";
-            sha256 = "1xb8lyarc7mpi86yflnlgyllh9hfwb9z304f19dx409gqpia99sc";
+          redmine_env_auth = pkgs.fetchFromGitHub {
+            owner = "Intera";
+            repo = "redmine_env_auth";
+            rev = "0.7";
+            sha256 = "ptiXR2MUmf+9d4lUW2LmToP4brhdONB4cNi+rY86CCQ=";
           };
         };
         themes = {
diff --git a/pkgs/games/stockfish/default.nix b/pkgs/games/stockfish/default.nix
index ef9c7fbe4d64..5956539e5741 100644
--- a/pkgs/games/stockfish/default.nix
+++ b/pkgs/games/stockfish/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl }:
+{ lib, stdenv, fetchurl, fetchFromGitHub }:
 
 with lib;
 
@@ -26,9 +26,11 @@ stdenv.mkDerivation {
   pname = "stockfish";
   inherit version;
 
-  src = fetchurl {
-    url = "https://github.com/official-stockfish/Stockfish/archive/sf_${version}.tar.gz";
-    sha256 = "16980aicm5i6i9252239q4f9bcxg1gnqkv6nphrmpz4drg8i3v6i";
+  src = fetchFromGitHub {
+    owner = "official-stockfish";
+    repo = "Stockfish";
+    rev = "sf_${version}";
+    sha256 = "YlBg3cC2hnZOhnWXoNpkrcQZhAakq3EvCcHZcvmqnm0=";
   };
 
   # This addresses a linker issue with Darwin
diff --git a/pkgs/servers/matterbridge/default.nix b/pkgs/servers/matterbridge/default.nix
index d6865df66cdb..9dda0859a222 100644
--- a/pkgs/servers/matterbridge/default.nix
+++ b/pkgs/servers/matterbridge/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildGoModule, fetchurl }:
+{ lib, buildGoModule, fetchFromGitHub }:
 
 buildGoModule rec {
   pname = "matterbridge";
@@ -8,9 +8,11 @@ buildGoModule rec {
 
   doCheck = false;
 
-  src = fetchurl {
-    url = "https://github.com/42wim/matterbridge/archive/v${version}.tar.gz";
-    sha256 = "sha256-yV805OWFNOxKIGd6t2kRcUzdB8xYWYHFK+W2u/QPTXg=";
+  src = fetchFromGitHub {
+    owner = "42wim";
+    repo = "matterbridge";
+    rev = "v${version}";
+    sha256 = "QPi4eCxverfBwYeE1fvx2FkQucOFCQkzoq/XhV2s2Gg=";
   };
 
   meta = with lib; {
diff --git a/pkgs/tools/misc/txt2man/default.nix b/pkgs/tools/misc/txt2man/default.nix
index 27ff219a6e13..1ed0484cb8bd 100644
--- a/pkgs/tools/misc/txt2man/default.nix
+++ b/pkgs/tools/misc/txt2man/default.nix
@@ -1,12 +1,14 @@
-{ lib, stdenv, fetchurl, coreutils, gawk }:
+{ lib, stdenv, fetchFromGitHub, coreutils, gawk }:
 
 stdenv.mkDerivation rec {
   pname = "txt2man";
   version = "1.7.1";
 
-  src = fetchurl {
-    url = "https://github.com/mvertes/txt2man/archive/${pname}-${version}.tar.gz";
-    sha256 = "0ka3krmblsprv0v6h6wnm8lv08w30z0ynfnbwns6alks5gx1p6sd";
+  src = fetchFromGitHub {
+    owner = "mvertes";
+    repo = "txt2man";
+    rev = "${pname}-${version}";
+    sha256 = "Aqi5PNNaaM/tr9A/7vKeafYKYIs/kHbwHzE7+R/9r9s=";
   };
 
   preConfigure = ''
