From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.hiyapyco: Remove postPatch
Date: Sat, 17 Sep 2022 03:07:25 +0000
Message-ID: <191597.patch.46acbdc12380@nixpkgs.nixlore.dev>
In-Reply-To: <191597@nixpkgs.nixlore.dev>
References: <191597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191597/commits/46acbdc12380f054bee95c592f03bb407e55162c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hiyapyco/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/python-modules/hiyapyco/default.nix b/pkgs/development/python-modules/hiyapyco/default.nix
index 10d72875b33a..0742496f8a91 100644
--- a/pkgs/development/python-modules/hiyapyco/default.nix
+++ b/pkgs/development/python-modules/hiyapyco/default.nix
@@ -21,13 +21,6 @@ buildPythonPackage rec {
     jinja2
   ];
 
-  postPatch = ''
-    # Should no longer be needed with the next release
-    # https://github.com/zerwes/hiyapyco/pull/42
-    substituteInPlace setup.py \
-      --replace "Jinja2>1,<3" "Jinja2>1"
-  '';
-
   checkPhase = ''
     set -e
     find test -name 'test_*.py' -exec python {} \;
