From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] python3.pkgs.backports_abc: fetch source from git, not PyPI
Date: Sat, 11 Dec 2021 14:04:56 +0000
Message-ID: <150251.patch.9d20bfac0531@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251/commits/9d20bfac05317bc57e6dc825d1228c5bf635df0a
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploads to PyPI often do not include tests or documentation.
---
 .../python-modules/backports_abc/default.nix           | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/backports_abc/default.nix b/pkgs/development/python-modules/backports_abc/default.nix
index d67117613d7f..9e06a9b3432b 100644
--- a/pkgs/development/python-modules/backports_abc/default.nix
+++ b/pkgs/development/python-modules/backports_abc/default.nix
@@ -1,6 +1,6 @@
 { lib
 , buildPythonPackage
-, fetchPypi
+, fetchFromGitHub
 , python
 }:
 
@@ -8,9 +8,11 @@ buildPythonPackage rec {
   pname = "backports_abc";
   version = "0.5";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "033be54514a03e255df75c5aee8f9e672f663f93abb723444caec8fe43437bde";
+  src = fetchFromGitHub {
+     owner = "cython";
+     repo = "backports_abc";
+     rev = "0.5";
+     sha256 = "1myg9k25p95dcng3rsn7kvc56ly3lbx4pbvfy7al5zk3mvjvzixk";
   };
 
   checkPhase = ''
