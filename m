From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] slmenu: remove
Date: Thu, 06 Apr 2023 17:02:52 +0000
Message-ID: <225019.patch.03ead006e08f@nixpkgs.nixlore.dev>
In-Reply-To: <225019@nixpkgs.nixlore.dev>
References: <225019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225019/commits/03ead006e08f9f91a0b9f3249bff05dd6fee5ac9
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream is gone and the package hadn't been updated in a long time
---
 pkgs/applications/misc/slmenu/default.nix | 19 -------------------
 pkgs/top-level/aliases.nix                |  1 +
 pkgs/top-level/all-packages.nix           |  2 --
 3 files changed, 1 insertion(+), 21 deletions(-)
 delete mode 100644 pkgs/applications/misc/slmenu/default.nix

diff --git a/pkgs/applications/misc/slmenu/default.nix b/pkgs/applications/misc/slmenu/default.nix
deleted file mode 100644
index 80aedd574187..000000000000
--- a/pkgs/applications/misc/slmenu/default.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-{lib, stdenv, fetchhg}:
-
-stdenv.mkDerivation {
-  pname = "slmenu";
-  version = "hg-2012-02-01";
-
-  src = fetchhg {
-    url = "https://bitbucket.org/rafaelgg/slmenu/";
-    rev = "7e74fa5db73e8b018da48d50dbbaf11cb5c62d13";
-    sha256 = "0zb7mm8344d3xmvrl62psazcabfk75pp083jqkmywdsrikgjagv6";
-  };
-  makeFlags = [ "PREFIX=$(out)" ];
-  meta = with lib; {
-    description = "A console dmenu-like tool";
-    license = licenses.mit;
-    maintainers = with maintainers; [ raskin ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 2f61cd10a6a5..5c5b49f4305c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1471,6 +1471,7 @@ mapAliases ({
   slack-dark = slack; # Added 2020-03-27
   sleepyhead = throw "'sleepyhead' has been renamed to/replaced by 'OSCAR'"; # Added 2022-11-20
   slic3r-prusa3d = throw "'slic3r-prusa3d' has been renamed to/replaced by 'prusa-slicer'"; # Converted to throw 2022-02-22
+  slmenu = throw "slmenu has been removed (upstream is gone)"; # Added 2023-04-06
   slurm-full = throw "'slurm-full' has been renamed to/replaced by 'slurm'"; # Converted to throw 2022-02-22
   slurm-llnl = slurm; # renamed July 2017
   slurm-llnl-full = slurm-full; # renamed July 2017
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 53a4d1b299fe..2bce56611de1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33511,8 +33511,6 @@ with pkgs;
 
   SkypeExport = callPackage ../applications/networking/instant-messengers/SkypeExport { };
 
-  slmenu = callPackage ../applications/misc/slmenu { };
-
   slop = callPackage ../tools/misc/slop { };
 
   slowhttptest = callPackage ../tools/security/slowhttptest { };
