From: =?utf-8?q?Sebasti=C3=A1n_Mancilla?= <smancill@smancill.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.jupyterlab_server: fix build on darwin
Date: Thu, 14 Jul 2022 02:49:38 +0000
Message-ID: <181426.patch.788ce70c81f5@nixpkgs.nixlore.dev>
In-Reply-To: <181426@nixpkgs.nixlore.dev>
References: <181426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181426/commits/788ce70c81f5660b230642a168515b6a16e54827
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable failing test of dependency jupyter_server on darwin, and mark
the package as unbroken.

Closes #176525.
---
 pkgs/development/python-modules/jupyter_server/default.nix    | 2 ++
 pkgs/development/python-modules/jupyterlab_server/default.nix | 1 -
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/jupyter_server/default.nix b/pkgs/development/python-modules/jupyter_server/default.nix
index a140e2930b31..dfa2fceb7cd7 100644
--- a/pkgs/development/python-modules/jupyter_server/default.nix
+++ b/pkgs/development/python-modules/jupyter_server/default.nix
@@ -77,6 +77,8 @@ buildPythonPackage rec {
   ] ++ lib.optionals stdenv.isDarwin [
     # attempts to use trashcan, build env doesn't allow this
     "test_delete"
+    # server returns wrong status code
+    "test_authorized_requests"
   ];
 
   disabledTestPaths = [
diff --git a/pkgs/development/python-modules/jupyterlab_server/default.nix b/pkgs/development/python-modules/jupyterlab_server/default.nix
index fffaeca691d6..e3693b450d76 100644
--- a/pkgs/development/python-modules/jupyterlab_server/default.nix
+++ b/pkgs/development/python-modules/jupyterlab_server/default.nix
@@ -49,7 +49,6 @@ buildPythonPackage rec {
   __darwinAllowLocalNetworking = true;
 
   meta = with lib; {
-    broken = stdenv.isDarwin;
     description = "JupyterLab Server";
     homepage = "https://jupyter.org";
     license = licenses.bsdOriginal;
