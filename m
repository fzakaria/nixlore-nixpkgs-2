From: "Joseph Lucas" <lucas.jojo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] review SuperSandro2000
Date: Mon, 04 Oct 2021 12:48:34 +0000
Message-ID: <140477.patch.16afe53ae9ef@nixpkgs.nixlore.dev>
In-Reply-To: <140477@nixpkgs.nixlore.dev>
References: <140477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140477/commits/16afe53ae9ef1603b99aeb299dd5974e4dd32a52
X-GitHub-Login: JosephLucas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/taler/default.nix | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/networking/taler/default.nix b/pkgs/applications/networking/taler/default.nix
index 0a116923c972..debd4931901f 100644
--- a/pkgs/applications/networking/taler/default.nix
+++ b/pkgs/applications/networking/taler/default.nix
@@ -34,6 +34,10 @@ in rec {
     propagatedBuildInputs = [ gnunet' ];
     configureFlags = [ "--with-gnunet=${gnunet'}" ];
     checkInputs = [ wget curl ];
+    # FIXME: at least one test wants to access a postgres db:
+    # `ERROR Database connection to 'postgres:///talercheck' failed: could not connect to server: No such file or directory`
+    doInstallCheck = false;
+    checkTarget = "check";
     meta = with lib; {
       description = ''
         Taler is an electronic payment system providing the ability to pay
@@ -49,12 +53,6 @@ in rec {
       license = licenses.agpl3Plus;
       platforms = platforms.gnu ++ platforms.linux;
     };
-    # FIXME: at least one test wants to access a postgres db:
-    # `ERROR Database connection to 'postgres:///talercheck' failed: could not connect to server: No such file or directory`
-    doInstallCheck = false;
-    installCheck = ''
-      make check
-    '';
   };
 
   taler-merchant = stdenv.mkDerivation rec {
@@ -78,16 +76,14 @@ in rec {
     configureFlags = [
       "--with-gnunet=${gnunet'}"
       "--with-exchange=${taler-exchange}"
-  ];
+    ];
     preCheck = ''
       find . -name '*.sh' -exec sed -i -e 's%#!/bin/bash%#!${stdenv.shell}%g' -e 's%#!/usr/bin/env bash%#!${stdenv.shell}%g'{} \;
     '';
     doCheck = false; # `make check` is meant to be run after installation
     checkInputs = [ jq ];
     doInstallCheck = true;
-    installCheck = ''
-      make check
-    '';
+    checkTarget = "check";
     meta = with lib; {
       description = ''
         This is the GNU Taler merchant backend. It provides the logic that should run
