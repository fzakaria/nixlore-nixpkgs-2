From: =?utf-8?q?Danie=CC=88l_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.typer: improve build reliability
Date: Wed, 21 Dec 2022 07:09:57 +0000
Message-ID: <207067.patch.5738eafb4b4a@nixpkgs.nixlore.dev>
In-Reply-To: <207067@nixpkgs.nixlore.dev>
References: <207067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207067/commits/5738eafb4b4ac97016a3b0363fecfc243818b412
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Typer practically always fails to build on a machine with a lot
of parallelism available:

>10-typer> FAILED tests/test_completion/test_completion.py::test_install_completion

The issue is that Typer uses parallel tests, but has two tests
that modify the same file, leading to a race condition:

https://github.com/tiangolo/typer/blob/d7c4d0dd0a474358697dc4e3ab8a1ee3e19fc3bc/tests/test_completion/test_completion.py#L24
https://github.com/tiangolo/typer/blob/d7c4d0dd0a474358697dc4e3ab8a1ee3e19fc3bc/tests/test_completion/test_completion_install.py#L37

This change disables one of the two tests unconditionally to
avoid the race condition.
---
 pkgs/development/python-modules/typer/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/typer/default.nix b/pkgs/development/python-modules/typer/default.nix
index 35a946c6079b..c6f23ae988ac 100644
--- a/pkgs/development/python-modules/typer/default.nix
+++ b/pkgs/development/python-modules/typer/default.nix
@@ -53,12 +53,15 @@ buildPythonPackage rec {
   preCheck = ''
     export HOME=$(mktemp -d);
   '';
-  disabledTests = lib.optionals stdenv.isDarwin [
+
+  disabledTests = [
+    # This test changes the same file as test_completion_install_bash,
+    # reading to a race condition that causes the build to fail on
+    # builders with enough parallelism.
+    "test_install_completion"
+  ] ++ lib.optionals stdenv.isDarwin [
     # likely related to https://github.com/sarugaku/shellingham/issues/35
     "test_show_completion"
-    "test_install_completion"
-  ] ++ lib.optionals (stdenv.isLinux && stdenv.isAarch64) [
-    "test_install_completion"
   ];
 
   pythonImportsCheck = [
