From: "Kira Bruneau" <kira.bruneau@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] protontricks: don't hard code default wine in winetricks
Date: Sun, 13 Dec 2020 02:01:13 +0000
Message-ID: <106800.patch.57c9834f7d4f@nixpkgs.nixlore.dev>
In-Reply-To: <106800@nixpkgs.nixlore.dev>
References: <106800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106800/commits/57c9834f7d4f9dcad53175ab1abb1d7c0401de46
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reduces closure size by 1.8G
---
 pkgs/tools/package-management/protontricks/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/protontricks/default.nix b/pkgs/tools/package-management/protontricks/default.nix
index 2c6309336589..e4e60442c8fb 100644
--- a/pkgs/tools/package-management/protontricks/default.nix
+++ b/pkgs/tools/package-management/protontricks/default.nix
@@ -35,7 +35,11 @@ buildPythonApplication rec {
   makeWrapperArgs = [
     "--prefix PATH : ${lib.makeBinPath [
       steam-run
-      winetricks
+      (winetricks.override {
+        # Remove default build of wine to reduce closure size.
+        # Falls back to wine in PATH when --no-runtime is passed.
+        wine = null;
+      })
       zenity
     ]}"
   ];
