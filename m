From: "Khushraj Rathod" <khushraj.rathod@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bootstrap-studio: Use pname and version without declaring name
Date: Mon, 02 May 2022 17:22:31 +0000
Message-ID: <171290.patch.94026f2b2085@nixpkgs.nixlore.dev>
In-Reply-To: <171290@nixpkgs.nixlore.dev>
References: <171290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171290/commits/94026f2b20855f921e7cbcfbf394f0552a9f391a
X-GitHub-Login: khrj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/web/bootstrap-studio/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/web/bootstrap-studio/default.nix b/pkgs/development/web/bootstrap-studio/default.nix
index 34b169b88c6f..988c27981460 100644
--- a/pkgs/development/web/bootstrap-studio/default.nix
+++ b/pkgs/development/web/bootstrap-studio/default.nix
@@ -3,19 +3,17 @@
 let
   pname = "bootstrap-studio";
   version = "6.0.1";
-  name = "bootstrap-studio-${version}";
-  nameExecutable = pname;
   src = fetchurl {
     url = "https://bootstrapstudio.io/releases/desktop/${version}/Bootstrap%20Studio.AppImage";
     sha256 = "sha256-piRqIB/bCF0IBZfXdlXrc7gmPTIUDbk8xhP7X5ozyWg=";
   };
-  appimageContents = appimageTools.extractType2 { inherit name src; };
+  appimageContents = appimageTools.extractType2 { inherit pname version src; };
 in
 appimageTools.wrapType2 {
   inherit pname version src;
 
   extraInstallCommands = ''
-    mv $out/bin/${name} $out/bin/${pname}
+    mv $out/bin/${pname}-${version} $out/bin/${pname}
 
     install -m 444 -D ${appimageContents}/bstudio.desktop -t $out/share/applications
 
