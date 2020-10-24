From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opustags: init at 1.3.0
Date: Sat, 24 Oct 2020 12:38:24 +0000
Message-ID: <101536.r516274623@nixpkgs.nixlore.dev>
In-Reply-To: <101536@nixpkgs.nixlore.dev>
References: <101536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101536#pullrequestreview-516274623
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

To fix building on darwin and some little cleanup:
```patch
From 625232281d8868267770c143017051baddad7058 Mon Sep 17 00:00:00 2001
From: user <user@iMac.local>
Date: Sat, 24 Oct 2020 14:36:51 +0200
Subject: [PATCH] Fix build on darwin

---
 pkgs/applications/audio/opustags/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/opustags/default.nix b/pkgs/applications/audio/opustags/default.nix
index 36b9e0eb86d3..24d02c6ee0f5 100644
--- a/pkgs/applications/audio/opustags/default.nix
+++ b/pkgs/applications/audio/opustags/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, cmake, pkgconfig, libogg, fetchFromGitHub }:
+{ stdenv, lib, fetchFromGitHub, cmake, pkgconfig, libogg, libiconv }:
 stdenv.mkDerivation rec {
   name = "opustags";
   version = "1.3.0";
@@ -16,9 +16,10 @@ stdenv.mkDerivation rec {

   buildInputs = [ libogg ];

-  nativeBuildInputs = [ cmake pkgconfig ];
+  nativeBuildInputs = [ cmake pkgconfig ]
+    ++ lib.optional stdenv.isDarwin libiconv;

-  meta = with stdenv.lib; {
+  meta = with lib; {
     homepage = "https://github.com/fmang/opustags";
     description = "Ogg Opus tags editor";
     platforms = platforms.all;
--
2.28.0
```
