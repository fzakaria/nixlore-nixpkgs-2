From: "Xaver Hellauer" <xaver.hellauer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Use upstream Makefile
Date: Tue, 28 Jul 2020 15:06:28 +0000
Message-ID: <94085.patch.cafe0e2cb1ba@nixpkgs.nixlore.dev>
In-Reply-To: <94085@nixpkgs.nixlore.dev>
References: <94085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94085/commits/cafe0e2cb1bac4c281cfdb8789519476a03127c0
X-GitHub-Login: xaverh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since v 6.1 upstream provides a Makefile, therefore I removed the install steps in `installPhase`.
---
 pkgs/applications/misc/clipmenu/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/misc/clipmenu/default.nix b/pkgs/applications/misc/clipmenu/default.nix
index c4155daab82a..c143f7044500 100644
--- a/pkgs/applications/misc/clipmenu/default.nix
+++ b/pkgs/applications/misc/clipmenu/default.nix
@@ -13,12 +13,13 @@ stdenv.mkDerivation rec {
     sha256 = "0ddj5xcwrdb2qvrndvhv8j6swcqc8dvv5i00pqk35rfk5mrl4hwv";
   };
 
-  buildInputs = [ makeWrapper ];
+  preBuild = ''
+    substituteInPlace ./Makefile --replace /usr "$out"
+  '';
 
-  installPhase = ''
-    mkdir -p $out/bin
-    cp clipdel clipmenu clipmenud $out/bin
+  buildInputs = [ makeWrapper xsel clipnotify ];
 
+  installPhase = ''
     for bin in $out/bin/*; do
       wrapProgram "$bin" --prefix PATH : "${runtimePath}"
     done
