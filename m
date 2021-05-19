From: "Hubert Jasudowicz" <hubert.jasudowicz@cert.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! pythonPackages.karton-yaramatcher: 1.1.0 -> 1.1.1
Date: Wed, 19 May 2021 11:05:58 +0000
Message-ID: <123668.patch.94cd3ca38bc9@nixpkgs.nixlore.dev>
In-Reply-To: <123668@nixpkgs.nixlore.dev>
References: <123668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123668/commits/94cd3ca38bc96f986cd1ca31383fa86d5c568bd3
X-GitHub-Login: chivay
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
