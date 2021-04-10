From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python2Packages.matplotlib: remove invalid libs.system_freetype setup option
Date: Sat, 10 Apr 2021 10:46:43 +0000
Message-ID: <119008.patch.de797ef97e10@nixpkgs.nixlore.dev>
In-Reply-To: <119008@nixpkgs.nixlore.dev>
References: <119008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119008/commits/de797ef97e107b967e3283f4096a46e7b9b0b00d
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/matplotlib/2.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/matplotlib/2.nix b/pkgs/development/python-modules/matplotlib/2.nix
index 63254e8f5f3f..e0879050704d 100644
--- a/pkgs/development/python-modules/matplotlib/2.nix
+++ b/pkgs/development/python-modules/matplotlib/2.nix
@@ -56,9 +56,6 @@ buildPythonPackage rec {
 
   passthru.config = {
     directories = { basedirlist = "."; };
-    libs = {
-      system_freetype = true;
-    };
   };
   setup_cfg = writeText "setup.cfg" (lib.generators.toINI {} passthru.config);
   preBuild = ''
