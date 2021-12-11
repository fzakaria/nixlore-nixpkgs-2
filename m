From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] python3.pkgs.cypari2: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:06:11 +0000
Message-ID: <150251.patch.42ea7c42454b@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/42ea7c42454b6c36c70bd04749a9a37ad6562ee4
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/cypari2/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cypari2/default.nix b/pkgs/development/python-modules/cypari2/default.nix
index a553aeab65c0..596234eeb1ca 100644
--- a/pkgs/development/python-modules/cypari2/default.nix
+++ b/pkgs/development/python-modules/cypari2/default.nix
@@ -2,7 +2,7 @@
 , buildPythonPackage
 , python
 , fetchpatch
-, fetchPypi
+, fetchFromGitHub
 , pari
 , gmp
 , cython
@@ -14,9 +14,11 @@ buildPythonPackage rec {
   # upgrade may break sage, please test the sage build or ping @timokau on upgrade
   version = "2.1.2";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "03cd45edab8716ebbfdb754e65fea72e873c73dc91aec098fe4a01e35324ac7a";
+  src = fetchFromGitHub {
+     owner = "defeo";
+     repo = "cypari2";
+     rev = "2.1.2b1";
+     sha256 = "1f43ygyxn10nysajvina0bsbmdp5hyb8j5xagc2y5xwz61jbk164";
   };
 
   patches = [
