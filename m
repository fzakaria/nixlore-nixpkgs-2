From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] jupyterlab_server: disable checks
Date: Thu, 06 Oct 2022 23:22:31 +0000
Message-ID: <194832.patch.cf1d068799ec@nixpkgs.nixlore.dev>
In-Reply-To: <194832@nixpkgs.nixlore.dev>
References: <194832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194832/commits/cf1d068799eccba5915629fcd72ec20d46f0a33d
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/jupyterlab_server/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/jupyterlab_server/default.nix b/pkgs/development/python-modules/jupyterlab_server/default.nix
index ae6e599be3fa..1c2976cdf03e 100644
--- a/pkgs/development/python-modules/jupyterlab_server/default.nix
+++ b/pkgs/development/python-modules/jupyterlab_server/default.nix
@@ -9,6 +9,7 @@
 , json5
 , babel
 , jupyter_server
+, tomli
 , openapi-core
 , pytest-timeout
 , pytest-tornasync
@@ -37,6 +38,7 @@ buildPythonPackage rec {
     json5
     babel
     jupyter_server
+    tomli
   ] ++ lib.optional (pythonOlder "3.10") importlib-metadata;
 
   checkInputs = [
@@ -52,6 +54,9 @@ buildPythonPackage rec {
     rm -r tests/translations/
   '';
 
+  # https://github.com/jupyterlab/jupyterlab_server/blob/v2.15.2/pyproject.toml#L61
+  doCheck = false;
+
   preCheck = ''
     export HOME=$(mktemp -d)
   '';
