From: "Philipp Woelfel" <philipp.woelfel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "pdfstudio2022, pdfstudioviewer: mark broken"
Date: Mon, 24 Apr 2023 16:32:43 +0000
Message-ID: <227978.patch.89f9c06a8884@nixpkgs.nixlore.dev>
In-Reply-To: <227978@nixpkgs.nixlore.dev>
References: <227978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227978/commits/89f9c06a88848769d72c8e3f996d7c29864d1adf
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 756c5ea52573f6ce302daf23f4428e92e539a702.
---
 pkgs/applications/misc/pdfstudio/common.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/misc/pdfstudio/common.nix b/pkgs/applications/misc/pdfstudio/common.nix
index 17bbd6dfc889..f6ee41786950 100644
--- a/pkgs/applications/misc/pdfstudio/common.nix
+++ b/pkgs/applications/misc/pdfstudio/common.nix
@@ -5,7 +5,6 @@
 , version
 , desktopName
 , longDescription
-, broken ? false
 , buildFHSEnv
 , extraBuildInputs ? [ ]
 , jdk
@@ -95,7 +94,6 @@ buildFHSEnv {
     ];
     license = licenses.unfree;
     platforms = platforms.linux;
-    inherit broken;
     mainProgram = pname;
     maintainers = [ maintainers.pwoelfel ];
   };
