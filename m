From: "Pierre Bourdon" <delroth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python3Packages.feedparser: run tests at build time
Date: Sun, 25 Oct 2020 08:50:29 +0000
Message-ID: <101635.patch.9aea33faeed4@nixpkgs.nixlore.dev>
In-Reply-To: <101635@nixpkgs.nixlore.dev>
References: <101635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101635/commits/9aea33faeed4bde0b251f4b4a03589c81932238f
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally we would use tox, but upstream doesn't seem to include tox.ini
in their sdist at the moment.
---
 pkgs/development/python-modules/feedparser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/feedparser/default.nix b/pkgs/development/python-modules/feedparser/default.nix
index 68236f007aa6..1fd2af562f3f 100644
--- a/pkgs/development/python-modules/feedparser/default.nix
+++ b/pkgs/development/python-modules/feedparser/default.nix
@@ -3,6 +3,7 @@
 , fetchPypi
 , isPy3k
 , sgmllib3k
+, tox
 }:
 
 buildPythonPackage rec {
@@ -18,8 +19,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ sgmllib3k ];
 
-  # lots of networking failures
-  doCheck = false;
+  checkPhase = "python tests/runtests.py";
 
   meta = with stdenv.lib; {
     homepage = "https://github.com/kurtmckee/feedparser";
