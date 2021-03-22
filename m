From: =?utf-8?q?Mat=C3=ADas_Lang?= <shareman1204@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages: fix nix-shell development environments
Date: Mon, 22 Mar 2021 01:07:59 +0000
Message-ID: <117157.patch.53737f79cf1e@nixpkgs.nixlore.dev>
In-Reply-To: <117157@nixpkgs.nixlore.dev>
References: <117157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117157/commits/53737f79cf1ee94e088da1d03291ab901d053713
X-GitHub-Login: cript0nauta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A change in setuptools v49.0.0 broke the development mode of Python
packages inside nix-shell. This workaround fixes it.

Closes #108525.
---
 .../python/hooks/setuptools-build-hook.sh             | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/interpreters/python/hooks/setuptools-build-hook.sh b/pkgs/development/interpreters/python/hooks/setuptools-build-hook.sh
index 311590425e68..31d68e7ab06c 100644
--- a/pkgs/development/interpreters/python/hooks/setuptools-build-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/setuptools-build-hook.sh
@@ -31,6 +31,17 @@ setuptoolsShellHook() {
         mkdir -p "$tmp_path/@pythonSitePackages@"
         eval "@pythonInterpreter@ -m pip install -e . --prefix $tmp_path \
           --no-build-isolation >&2"
+
+        # setuptools no longer installs a site.py file since version 49. Using
+        # a sitecustomize.py file is a workaround for making nix-shell
+        # environments work again.
+        # See https://github.com/pypa/setuptools/issues/2612
+        cat >"$tmp_path/@pythonSitePackages@/sitecustomize.py" <<EOF
+import site
+import pathlib
+here = pathlib.Path(__file__).parent
+site.addsitedir(str(here))
+EOF
     fi
 
     runHook postShellHook
