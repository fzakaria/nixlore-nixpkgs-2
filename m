From: "Patrick Jackson" <patrick@jackson.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] textadept: Fix compilation using an older version of gcc
Date: Wed, 25 May 2022 23:46:27 +0000
Message-ID: <174632.patch.3b8b85bac497@nixpkgs.nixlore.dev>
In-Reply-To: <174632@nixpkgs.nixlore.dev>
References: <174632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174632/commits/3b8b85bac4976a29cf7e0fe9ec8527d61e0437a2
X-GitHub-Login: arcuru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/textadept/10/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/textadept/10/default.nix b/pkgs/applications/editors/textadept/10/default.nix
index fe22f3424f2e..a45edc6c1a5d 100644
--- a/pkgs/applications/editors/textadept/10/default.nix
+++ b/pkgs/applications/editors/textadept/10/default.nix
@@ -1,6 +1,6 @@
-{ lib, stdenv, fetchhg, fetchurl, gtk2, glib, pkg-config, unzip, ncurses, zip }:
+{ lib, gcc10Stdenv, fetchhg, fetchurl, gtk2, glib, pkg-config, unzip, ncurses, zip }:
 
-stdenv.mkDerivation rec {
+gcc10Stdenv.mkDerivation rec {
   version = "10.8";
   pname = "textadept";
 
