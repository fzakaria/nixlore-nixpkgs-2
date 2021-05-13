From: "Hubert Jasudowicz" <hubert.jasudowicz@cert.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] fixup! pythonPackages.karton-yaramatcher: 1.1.0 -> 1.1.1
Date: Thu, 13 May 2021 20:14:15 +0000
Message-ID: <122883.patch.159a7e6bf445@nixpkgs.nixlore.dev>
In-Reply-To: <122883@nixpkgs.nixlore.dev>
References: <122883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122883/commits/159a7e6bf4455941ff5599bd66b42be95e223a83
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove yara-python substitution
---
 .../python-modules/karton-yaramatcher/default.nix            | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/karton-yaramatcher/default.nix b/pkgs/development/python-modules/karton-yaramatcher/default.nix
index ac4a7b05b910..6183e9500059 100644
--- a/pkgs/development/python-modules/karton-yaramatcher/default.nix
+++ b/pkgs/development/python-modules/karton-yaramatcher/default.nix
@@ -22,11 +22,6 @@ buildPythonPackage rec {
     yara-python
   ];
 
-  postPatch = ''
-    substituteInPlace requirements.txt \
-      --replace "yara-python==4.0.2" "yara-python" \
-  '';
-
   checkPhase = ''
     runHook preCheck
     ${python.interpreter} -m unittest discover
