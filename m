From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] python3.pkgs.clint: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:05:45 +0000
Message-ID: <150251.patch.7781a6930283@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/7781a6930283ddd77d73abb6c0aa0dc9faac255c
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 pkgs/development/python-modules/clint/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/clint/default.nix b/pkgs/development/python-modules/clint/default.nix
index 66e2d5f52f38..eda143927f4e 100644
--- a/pkgs/development/python-modules/clint/default.nix
+++ b/pkgs/development/python-modules/clint/default.nix
@@ -1,6 +1,6 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , python
 , mock
 , blessings
@@ -15,9 +15,11 @@ buildPythonPackage rec {
   pname = "clint";
   version = "0.5.1";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1an5lkkqk1zha47198p42ji3m94xmzx1a03dn7866m87n4r4q8h5";
+  src = fetchFromGitHub {
+     owner = "kennethreitz";
+     repo = "clint";
+     rev = "v0.5.1";
+     sha256 = "1qv7d8h16klk3n9a8aw6bldpg3gxvvpffzrwjwq83yjrynn1psww";
   };
 
   LC_ALL="en_US.UTF-8";
