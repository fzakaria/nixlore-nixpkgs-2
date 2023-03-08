From: "paumr" <paum@bdisk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] archi: fixed webkit error
Date: Wed, 08 Mar 2023 01:16:46 +0000
Message-ID: <220080.patch.71048cdd954f@nixpkgs.nixlore.dev>
In-Reply-To: <220080@nixpkgs.nixlore.dev>
References: <220080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220080/commits/71048cdd954fe8763caf26009fc1c71de26a4c58
X-GitHub-Login: paumr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the following exception (triggered upon startup):
Please ensure that WebKit with its GTK 3.x bindings is installed....
---
 pkgs/tools/misc/archi/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/misc/archi/default.nix b/pkgs/tools/misc/archi/default.nix
index 14465cc3a945..562faa171c50 100644
--- a/pkgs/tools/misc/archi/default.nix
+++ b/pkgs/tools/misc/archi/default.nix
@@ -5,6 +5,7 @@
 , makeWrapper
 , jdk
 , libsecret
+, webkitgtk
 }:
 
 stdenv.mkDerivation rec {
@@ -43,6 +44,7 @@ stdenv.mkDerivation rec {
 
         install -D -m755 Archi $out/libexec/Archi
         makeWrapper $out/libexec/Archi $out/bin/Archi \
+          --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath ([ webkitgtk ])} \
           --prefix PATH : ${jdk}/bin
       ''
     else
