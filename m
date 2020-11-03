From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/37] yle-dl: fix expression
Date: Tue, 03 Nov 2020 11:05:50 +0000
Message-ID: <102613.patch.3c132e319e79@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613/commits/3c132e319e790d5ebd3b1d9bb89da77a699e2657
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/yle-dl/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/yle-dl/default.nix b/pkgs/tools/misc/yle-dl/default.nix
index 8b25d599cc35..2cc23374726d 100644
--- a/pkgs/tools/misc/yle-dl/default.nix
+++ b/pkgs/tools/misc/yle-dl/default.nix
@@ -12,9 +12,11 @@ python3Packages.buildPythonApplication rec {
   };
 
   requiredPythonModules = with python3Packages; [
-    attrs ConfigArgParse ffmpeg_3 future lxml requests
+    attrs ConfigArgParse future lxml requests
+  ];
+  makeWrapperArgs = [
+    "--prefix PATH ${stdenv.lib.makeBinPath [ ffmpeg_3 rtmpdump php wget ]}"
   ];
-  requiredPythonModules = [ rtmpdump php wget ];
 
   doCheck = false; # tests require network access
   checkInputs = with python3Packages; [ ffmpeg_3 pytest pytestrunner ];
@@ -24,6 +26,5 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://aajanki.github.io/yle-dl/";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ dezgeg SuperSandro2000 ];
-    platforms = platforms.unix;
   };
 }
