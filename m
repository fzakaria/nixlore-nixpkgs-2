From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maude: try what happens when we re-enable parallel building
Date: Fri, 21 Apr 2023 09:18:50 +0000
Message-ID: <227413.patch.b9f335aa6aec@nixpkgs.nixlore.dev>
In-Reply-To: <227413@nixpkgs.nixlore.dev>
References: <227413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227413/commits/b9f335aa6aecff305088a1cb52a01dbc9069c832
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests look good, maybe the build issue that broke this a while
ago has been fixed?
---
 pkgs/development/interpreters/maude/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/interpreters/maude/default.nix b/pkgs/development/interpreters/maude/default.nix
index 3a9343c26be8..23c2fed00c77 100644
--- a/pkgs/development/interpreters/maude/default.nix
+++ b/pkgs/development/interpreters/maude/default.nix
@@ -55,10 +55,7 @@ stdenv.mkDerivation {
     install -D -m 444 full-maude.maude $out/share/maude/full-maude.maude
   '';
 
-  # bison -dv surface.yy -o surface.c
-  # mv surface.c surface.cc
-  # mv: cannot stat 'surface.c': No such file or directory
-  enableParallelBuilding = false;
+  enableParallelBuilding = true;
 
   meta = {
     broken = stdenv.isDarwin;
