From: "Victor Engmark" <vengmark@linz.govt.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vdrift: ShellCheck output file
Date: Thu, 09 Dec 2021 22:06:17 +0000
Message-ID: <149930.patch.7aa69c7ea1c8@nixpkgs.nixlore.dev>
In-Reply-To: <149930@nixpkgs.nixlore.dev>
References: <149930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149930/commits/7aa69c7ea1c8fe562e96e451a2526950c5a921fe
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/vdrift/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/games/vdrift/default.nix b/pkgs/games/vdrift/default.nix
index 04f65cf79379..cddda0c131a5 100644
--- a/pkgs/games/vdrift/default.nix
+++ b/pkgs/games/vdrift/default.nix
@@ -13,6 +13,7 @@
 , curl
 , gettext
 , writeTextFile
+, shellcheck
 
 , data ? fetchsvn {
     url = "svn://svn.code.sf.net/p/vdrift/code/vdrift-data";
@@ -57,6 +58,7 @@ let
 in writeTextFile {
   name = wrappedName;
   text = ''
+    # shellcheck shell=bash
     export VDRIFT_DATA_DIRECTORY="${data}"
     exec ${bin}/bin/vdrift "$@"
   '';
@@ -64,6 +66,7 @@ in writeTextFile {
   executable = true;
   checkPhase = ''
     ${stdenv.shell} -n $out/bin/vdrift
+    ${shellcheck}/bin/shellcheck "$out/bin/vdrift"
   '';
 } // {
   meta = bin.meta // {
