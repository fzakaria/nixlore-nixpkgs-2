From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] python3.pkgs.diceware: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:06:25 +0000
Message-ID: <150251.patch.3b3ea9877abc@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/3b3ea9877abce01abc743cb99d9a5d7084ff598a
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/diceware/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/diceware/default.nix b/pkgs/development/python-modules/diceware/default.nix
index d519aa76c8b1..e5c4cbcd60ce 100644
--- a/pkgs/development/python-modules/diceware/default.nix
+++ b/pkgs/development/python-modules/diceware/default.nix
@@ -1,4 +1,4 @@
-{ lib, buildPythonPackage, fetchPypi
+{ lib, buildPythonPackage, fetchFromGitHub
 , pytest-runner
 , setuptools
 , coverage, pytest
@@ -8,9 +8,11 @@ buildPythonPackage rec {
   pname = "diceware";
   version = "0.9.6";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0klb0ysybzlh2wihvir82hgq62v0jjmlcqklwajyms7c0p529yby";
+  src = fetchFromGitHub {
+     owner = "ulif";
+     repo = "diceware";
+     rev = "v0.9.6";
+     sha256 = "14z94wjdcnz4lvb7r0dsfx8qjndmxkc55dn5qy1namqs01s8n1hd";
   };
 
   nativeBuildInputs = [ pytest-runner ];
