From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] qtModule: combine conditionals inside evaluation brackets
Date: Sat, 30 Oct 2021 15:01:32 +0000
Message-ID: <143852.patch.27b6cf244519@nixpkgs.nixlore.dev>
In-Reply-To: <143852@nixpkgs.nixlore.dev>
References: <143852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143852/commits/27b6cf2445196ed10fbe06c2c9f64331ac0ac291
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/libraries/qt-5/qtModule.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-5/qtModule.nix b/pkgs/development/libraries/qt-5/qtModule.nix
index 245d94f909d2..12a9a85c7b79 100644
--- a/pkgs/development/libraries/qt-5/qtModule.nix
+++ b/pkgs/development/libraries/qt-5/qtModule.nix
@@ -45,7 +45,7 @@ mkDerivation (args // {
       exit 1
     fi
 
-    if [[ -z "$dontSyncQt" ]] && [[ -f sync.profile ]]; then
+    if [[ -z "$dontSyncQt" && -f sync.profile ]]; then
       syncqt.pl -version "''${version%%-*}"
     fi
   '';
