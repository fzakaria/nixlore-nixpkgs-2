From: "Colin Arnott" <colin@urandom.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] aaxtomp3: drop osh patch
Date: Mon, 13 Feb 2023 00:39:01 +0000
Message-ID: <216093.patch.dd1802c118c7@nixpkgs.nixlore.dev>
In-Reply-To: <216093@nixpkgs.nixlore.dev>
References: <216093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216093/commits/dd1802c118c77680c8a30a7d04d83489326a13a3
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has resolved oilshell/oil#1446, and nixpkgs consumed the fix.

(cherry picked from commit ce03e686a7143ac1b7dd07d6b44218372caa124e)
---
 pkgs/applications/audio/aaxtomp3/default.nix |  4 ----
 pkgs/applications/audio/aaxtomp3/osh.patch   | 15 ---------------
 2 files changed, 19 deletions(-)
 delete mode 100644 pkgs/applications/audio/aaxtomp3/osh.patch

diff --git a/pkgs/applications/audio/aaxtomp3/default.nix b/pkgs/applications/audio/aaxtomp3/default.nix
index 94fea0c8b9d1..59bd228d4751 100644
--- a/pkgs/applications/audio/aaxtomp3/default.nix
+++ b/pkgs/applications/audio/aaxtomp3/default.nix
@@ -27,10 +27,6 @@ resholve.mkDerivation rec {
     hash = "sha256-7a9ZVvobWH/gPxa3cFiPL+vlu8h1Dxtcq0trm3HzlQg=";
   };
 
-  # use whitespace to show osh arithmetic is not file redirection
-  # see: https://github.com/oilshell/oil/issues/1446
-  patches = [./osh.patch];
-
   postPatch = ''
     substituteInPlace AAXtoMP3 \
       --replace 'AAXtoMP3' 'aaxtomp3'
diff --git a/pkgs/applications/audio/aaxtomp3/osh.patch b/pkgs/applications/audio/aaxtomp3/osh.patch
deleted file mode 100644
index 548486c7b173..000000000000
--- a/pkgs/applications/audio/aaxtomp3/osh.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/AAXtoMP3 b/AAXtoMP3
-index 90566ad..71e94da 100755
---- a/AAXtoMP3
-+++ b/AAXtoMP3
-@@ -200,8 +200,8 @@ progressbar() {
- 
-   #draw progressbar with one # for every 5% and blank spaces for the missing part.
-   progressbar=""
--  for (( n=0; n<(percentage/5); n++ )) ; do progressbar="$progressbar#"; done
--  for (( n=0; n<(20-(percentage/5)); n++ )) ; do progressbar="$progressbar "; done
-+  for (( n=0; n< (percentage/5); n++ )) ; do progressbar="$progressbar#"; done
-+  for (( n=0; n< (20-(percentage/5)); n++ )) ; do progressbar="$progressbar "; done
- 
-   #print progressbar
-   echo -ne "Chapter splitting: |$progressbar| $print_percentage% ($part/$total chapters)\r"
