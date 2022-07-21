From: "WeebSorceress" <hello@weebsorceress.anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] anime-downloader: fix missing runtime dependencies
Date: Thu, 21 Jul 2022 16:28:39 +0000
Message-ID: <182354.patch.ad4214325c11@nixpkgs.nixlore.dev>
In-Reply-To: <182354@nixpkgs.nixlore.dev>
References: <182354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182354/commits/ad4214325c117c2c8b617b4d5a2a89bc91491e1c
X-GitHub-Login: IzumiRaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e3f26208bcee2d133c30de725b2aa7e6f63e40ae)
---
 pkgs/applications/video/anime-downloader/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/video/anime-downloader/default.nix b/pkgs/applications/video/anime-downloader/default.nix
index cf8edb33dd87..eb69f4be8155 100644
--- a/pkgs/applications/video/anime-downloader/default.nix
+++ b/pkgs/applications/video/anime-downloader/default.nix
@@ -11,12 +11,6 @@ python3.pkgs.buildPythonApplication rec {
     sha256 = "sha256-Uk2mtsSrb8fCD9JCFzvLBzMEB7ViVDrKPSOKy9ALJ6o=";
   };
 
-  buildInputs = with python3.pkgs; [
-    jsbeautifier
-    pycryptodome
-    requests
-  ];
-
   propagatedBuildInputs = [
     aria2
     mpv
@@ -27,8 +21,11 @@ python3.pkgs.buildPythonApplication rec {
     click
     coloredlogs
     fuzzywuzzy
+    jsbeautifier
+    pycryptodome
     pySmartDL
     pyqt5
+    requests
     requests-cache
     selenium
     tabulate
