From: "Alexandre Macabies" <web+oss@zopieux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pykms: fix invalid `Sequence` import
Date: Sun, 26 Jun 2022 19:38:30 +0000
Message-ID: <179245.patch.da4598f0d4a3@nixpkgs.nixlore.dev>
In-Reply-To: <179245@nixpkgs.nixlore.dev>
References: <179245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179245/commits/da4598f0d4a36e679ead40d7579b6829706fee88
X-GitHub-Login: zopieux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Importing `Sequence` from `collections` was long deprecated and
fails to import starting Python 3.10.0 alpha 5:
https://docs.python.org/3/whatsnew/changelog.html#:~:text=37324:
---
 pkgs/tools/networking/pykms/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/networking/pykms/default.nix b/pkgs/tools/networking/pykms/default.nix
index d648ff3ec1ed..ec02d9b2ce77 100644
--- a/pkgs/tools/networking/pykms/default.nix
+++ b/pkgs/tools/networking/pykms/default.nix
@@ -52,6 +52,9 @@ pypkgs.buildPythonApplication rec {
 
     substituteInPlace pykms_DB2Dict.py \
       --replace "'KmsDataBase.xml'" "'$siteDir/KmsDataBase.xml'"
+
+    substituteInPlace Etrigan.py \
+      --replace 'from collections import Sequence' 'from collections.abc import Sequence'
   '';
 
   format = "other";
