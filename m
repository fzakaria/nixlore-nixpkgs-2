From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] python3.pkgs.bitmath: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:11 +0000
Message-ID: <150251.patch.79456f29970c@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/79456f29970c641d0a4ab600c4b3b0181f2885f2
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/bitmath/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/bitmath/default.nix b/pkgs/development/python-modules/bitmath/default.nix
index 66a42858650c..b6cbc30b5b9c 100644
--- a/pkgs/development/python-modules/bitmath/default.nix
+++ b/pkgs/development/python-modules/bitmath/default.nix
@@ -1,12 +1,14 @@
-{ lib, buildPythonPackage, fetchPypi, isPy3k, progressbar231 ? null, progressbar33, mock }:
+{ lib, buildPythonPackage, fetchFromGitHub, isPy3k, progressbar231 ? null, progressbar33, mock }:
 
 buildPythonPackage rec {
   pname = "bitmath";
   version = "1.3.3.1";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "293325f01e65defe966853111df11d39215eb705a967cb115851da8c4cfa3eb8";
+  src = fetchFromGitHub {
+     owner = "tbielawa";
+     repo = "bitmath";
+     rev = "1.3.3.1";
+     sha256 = "1hln7rlvlmh7xs8axc9znf2hfdbsby7r0kzvwc39a3d8c7rxp81f";
   };
 
   checkInputs = [ (if isPy3k then progressbar33 else progressbar231) mock ];
