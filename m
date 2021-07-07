From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] Apply suggestions from code review
Date: Wed, 07 Jul 2021 09:16:24 +0000
Message-ID: <129522.patch.22e70af7e850@nixpkgs.nixlore.dev>
In-Reply-To: <129522@nixpkgs.nixlore.dev>
References: <129522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129522/commits/22e70af7e850fca872f3a5f8db574cf59892e0fe
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Vincent Laporte <vbgl@users.noreply.github.com>
---
 pkgs/development/ocaml-modules/resto/acl.nix        |  2 ++
 .../ocaml-modules/resto/cohttp-client.nix           | 13 +------------
 pkgs/development/ocaml-modules/resto/cohttp.nix     |  6 +-----
 pkgs/development/ocaml-modules/resto/default.nix    |  4 ++--
 .../ocaml-modules/resto/ezresto-directory.nix       |  6 +-----
 pkgs/development/ocaml-modules/resto/ezresto.nix    |  6 +-----
 6 files changed, 8 insertions(+), 29 deletions(-)

diff --git a/pkgs/development/ocaml-modules/resto/acl.nix b/pkgs/development/ocaml-modules/resto/acl.nix
index 623da2144b35..7ac05cd62da8 100644
--- a/pkgs/development/ocaml-modules/resto/acl.nix
+++ b/pkgs/development/ocaml-modules/resto/acl.nix
@@ -4,6 +4,8 @@ buildDunePackage {
   pname = "resto-acl";
   inherit (resto) src version meta useDune2 doCheck;
 
+    minimalOCamlVersion = "4.05";
+
   propagatedBuildInputs = [
     resto
     uri
diff --git a/pkgs/development/ocaml-modules/resto/cohttp-client.nix b/pkgs/development/ocaml-modules/resto/cohttp-client.nix
index b43a14a33c3d..c2599ef4df21 100644
--- a/pkgs/development/ocaml-modules/resto/cohttp-client.nix
+++ b/pkgs/development/ocaml-modules/resto/cohttp-client.nix
@@ -1,11 +1,6 @@
-{ lib
-, buildDunePackage
+{ buildDunePackage
 , resto
-, resto-directory
 , resto-cohttp
-, resto-cohttp-self-serving-client
-, resto-cohttp-server
-, ezresto-directory
 , uri
 , cohttp-lwt
 , lwt
@@ -21,10 +16,4 @@ buildDunePackage {
     cohttp-lwt
     lwt
   ];
-
-  checkInputs = [
-    resto-cohttp-server
-    ezresto-directory
-    # resto-cohttp-self-serving-client
-  ];
 }
diff --git a/pkgs/development/ocaml-modules/resto/cohttp.nix b/pkgs/development/ocaml-modules/resto/cohttp.nix
index 131a2208900c..3744fbc6aab6 100644
--- a/pkgs/development/ocaml-modules/resto/cohttp.nix
+++ b/pkgs/development/ocaml-modules/resto/cohttp.nix
@@ -1,4 +1,4 @@
-{ lib, buildDunePackage, resto, resto-directory, cohttp-lwt, resto-acl, }:
+{ buildDunePackage, resto, resto-directory, cohttp-lwt }:
 
 buildDunePackage {
   pname = "resto-cohttp";
@@ -8,8 +8,4 @@ buildDunePackage {
     resto-directory
     cohttp-lwt
   ];
-
-  checkInputs = [
-    resto-acl
-  ];
 }
diff --git a/pkgs/development/ocaml-modules/resto/default.nix b/pkgs/development/ocaml-modules/resto/default.nix
index c64ae741e2c7..13d55b1af210 100644
--- a/pkgs/development/ocaml-modules/resto/default.nix
+++ b/pkgs/development/ocaml-modules/resto/default.nix
@@ -1,4 +1,4 @@
-{ lib, fetchFromGitLab, buildDunePackage, uri, json-data-encoding, json-data-encoding-bson, ezjsonm, lwt }:
+{ lib, fetchFromGitLab, buildDunePackage, uri }:
 
 buildDunePackage rec {
   pname = "resto";
@@ -23,6 +23,6 @@ buildDunePackage rec {
     description = "A minimal OCaml library for type-safe HTTP/JSON RPCs";
     homepage = "https://gitlab.com/nomadic-labs/resto";
     license = lib.licenses.mit;
-    maintainers = lib.maintainers.ulrikstrid;
+    maintainers = [ lib.maintainers.ulrikstrid ];
   };
 }
diff --git a/pkgs/development/ocaml-modules/resto/ezresto-directory.nix b/pkgs/development/ocaml-modules/resto/ezresto-directory.nix
index 1696d4984432..fa208cc3fbb4 100644
--- a/pkgs/development/ocaml-modules/resto/ezresto-directory.nix
+++ b/pkgs/development/ocaml-modules/resto/ezresto-directory.nix
@@ -1,4 +1,4 @@
-{ lib, buildDunePackage, resto, resto-acl, resto-directory, ezresto, lwt }:
+{ buildDunePackage, resto, resto-directory, ezresto, lwt }:
 
 buildDunePackage {
   pname = "ezresto-directory";
@@ -10,8 +10,4 @@ buildDunePackage {
     resto
     lwt
   ];
-
-  checkInputs = [
-    resto-acl
-  ];
 }
diff --git a/pkgs/development/ocaml-modules/resto/ezresto.nix b/pkgs/development/ocaml-modules/resto/ezresto.nix
index 12f2045ddfb9..8b3b2c6cd71f 100644
--- a/pkgs/development/ocaml-modules/resto/ezresto.nix
+++ b/pkgs/development/ocaml-modules/resto/ezresto.nix
@@ -1,4 +1,4 @@
-{ lib, buildDunePackage, resto, resto-json, uri, lwt }:
+{ lib, buildDunePackage, resto, resto-json, uri }:
 
 buildDunePackage {
   pname = "ezresto";
@@ -9,8 +9,4 @@ buildDunePackage {
     resto
     resto-json
   ];
-
-  checkInputs = [
-    lwt
-  ];
 }
