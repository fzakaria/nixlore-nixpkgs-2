From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.typer: disable completion tests on all platforms
Date: Fri, 27 May 2022 22:52:42 +0000
Message-ID: <175034.patch.10d24302808e@nixpkgs.nixlore.dev>
In-Reply-To: <175034@nixpkgs.nixlore.dev>
References: <175034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175034/commits/10d24302808eb296c801a33423fb9a46569af534
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/typer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/typer/default.nix b/pkgs/development/python-modules/typer/default.nix
index 41835f9cf04d..8f57b4eec596 100644
--- a/pkgs/development/python-modules/typer/default.nix
+++ b/pkgs/development/python-modules/typer/default.nix
@@ -1,5 +1,4 @@
 { lib
-, stdenv
 , buildPythonPackage
 , fetchpatch
 , fetchPypi
@@ -44,8 +43,9 @@ buildPythonPackage rec {
   preCheck = ''
     export HOME=$(mktemp -d);
   '';
-  disabledTests = lib.optionals stdenv.isDarwin [
+  disabledTests = [
     # likely related to https://github.com/sarugaku/shellingham/issues/35
+    # update: these seem to cause problems on all platforms now
     "test_show_completion"
     "test_install_completion"
   ];
