From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] Align build inputs with what is in dune file
Date: Wed, 07 Jul 2021 09:16:25 +0000
Message-ID: <129522.patch.e141abc53070@nixpkgs.nixlore.dev>
In-Reply-To: <129522@nixpkgs.nixlore.dev>
References: <129522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129522/commits/e141abc530707fd98505c0c398b01c6ee7ba82f4
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/resto/cohttp-client.nix           |  7 ++++---
 .../resto/cohttp-self-serving-client.nix            | 13 +++++++++----
 .../ocaml-modules/resto/cohttp-server.nix           |  5 +++--
 pkgs/development/ocaml-modules/resto/cohttp.nix     |  1 +
 pkgs/development/ocaml-modules/resto/directory.nix  |  1 -
 5 files changed, 17 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/ocaml-modules/resto/cohttp-client.nix b/pkgs/development/ocaml-modules/resto/cohttp-client.nix
index c2599ef4df21..2dc651045ba5 100644
--- a/pkgs/development/ocaml-modules/resto/cohttp-client.nix
+++ b/pkgs/development/ocaml-modules/resto/cohttp-client.nix
@@ -1,8 +1,8 @@
 { buildDunePackage
 , resto
+, resto-directory
 , resto-cohttp
 , uri
-, cohttp-lwt
 , lwt
 }:
 
@@ -11,9 +11,10 @@ buildDunePackage {
   inherit (resto) src version meta useDune2 doCheck;
 
   propagatedBuildInputs = [
-    uri
+    resto
+    resto-directory
     resto-cohttp
-    cohttp-lwt
+    uri
     lwt
   ];
 }
diff --git a/pkgs/development/ocaml-modules/resto/cohttp-self-serving-client.nix b/pkgs/development/ocaml-modules/resto/cohttp-self-serving-client.nix
index 4dc486066eee..88f2ef25e6a8 100644
--- a/pkgs/development/ocaml-modules/resto/cohttp-self-serving-client.nix
+++ b/pkgs/development/ocaml-modules/resto/cohttp-self-serving-client.nix
@@ -1,10 +1,12 @@
 { lib
 , buildDunePackage
 , resto
-, uri
+, resto-directory
+, resto-acl
+, resto-cohttp
 , resto-cohttp-client
 , resto-cohttp-server
-, cohttp-lwt
+, uri
 , lwt
 }:
 
@@ -13,10 +15,13 @@ buildDunePackage {
   inherit (resto) src version meta useDune2 doCheck;
 
   propagatedBuildInputs = [
-    uri
+    resto
+    resto-directory
+    resto-acl
+    resto-cohttp
     resto-cohttp-client
     resto-cohttp-server
-    cohttp-lwt
+    uri
     lwt
   ];
 }
diff --git a/pkgs/development/ocaml-modules/resto/cohttp-server.nix b/pkgs/development/ocaml-modules/resto/cohttp-server.nix
index 827f8834dc61..61a5d93e9fc3 100644
--- a/pkgs/development/ocaml-modules/resto/cohttp-server.nix
+++ b/pkgs/development/ocaml-modules/resto/cohttp-server.nix
@@ -1,8 +1,8 @@
 { lib
 , buildDunePackage
 , resto
-, resto-acl
 , resto-directory
+, resto-acl
 , resto-cohttp
 , cohttp-lwt-unix
 , conduit-lwt-unix
@@ -14,9 +14,10 @@ buildDunePackage {
   inherit (resto) src version meta useDune2 doCheck;
 
   propagatedBuildInputs = [
+    resto
     resto-directory
-    resto-cohttp
     resto-acl
+    resto-cohttp
     cohttp-lwt-unix
     conduit-lwt-unix
     lwt
diff --git a/pkgs/development/ocaml-modules/resto/cohttp.nix b/pkgs/development/ocaml-modules/resto/cohttp.nix
index 3744fbc6aab6..c29e589057c2 100644
--- a/pkgs/development/ocaml-modules/resto/cohttp.nix
+++ b/pkgs/development/ocaml-modules/resto/cohttp.nix
@@ -5,6 +5,7 @@ buildDunePackage {
   inherit (resto) src version meta useDune2 doCheck;
 
   propagatedBuildInputs = [
+    resto
     resto-directory
     cohttp-lwt
   ];
diff --git a/pkgs/development/ocaml-modules/resto/directory.nix b/pkgs/development/ocaml-modules/resto/directory.nix
index 6c545d63097a..7539bf98ffd6 100644
--- a/pkgs/development/ocaml-modules/resto/directory.nix
+++ b/pkgs/development/ocaml-modules/resto/directory.nix
@@ -6,7 +6,6 @@ buildDunePackage {
 
   propagatedBuildInputs = [
     resto
-    resto-json
     lwt
   ];
 }
