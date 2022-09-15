From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mypy: add `setuptools` to runtime dependencies
Date: Thu, 15 Sep 2022 07:05:16 +0000
Message-ID: <191279.patch.bbcc1e2d5738@nixpkgs.nixlore.dev>
In-Reply-To: <191279@nixpkgs.nixlore.dev>
References: <191279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191279/commits/bbcc1e2d57384dc406d2513c6f21c22267c8e291
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/185815 exposed missing
`setuptools` test dependency in `staging`:
https://github.com/NixOS/nixpkgs/pull/185815#issuecomment-1247660712

    $ nix build --no-link -f. -L mypy
    ...
    python3.10-mypy>   File "/nix/store/xbxx4rybspani1wxp7aph1925z2f8prp-python3.10-pip-22.1.2/lib/python3.10/site-packages/pip/_vendor/pep517/wrappers.py", line 332, in _call_hook
    python3.10-mypy>     raise BackendUnavailable(data.get('traceback', ''))
    python3.10-mypy> pip._vendor.pep517.wrappers.BackendUnavailable: Traceback (most recent call last):
    python3.10-mypy>   File "/nix/store/xbxx4rybspani1wxp7aph1925z2f8prp-python3.10-pip-22.1.2/lib/python3.10/site-packages/pip/_vendor/pep517/in_process/_in_process.py", line 89, in _build_backend
    python3.10-mypy>     obj = import_module(mod_path)
    ...
    python3.10-mypy> ModuleNotFoundError: No module named 'setuptools'

The change adds a runtime depend to `setuptools` for `pip`.
---
 pkgs/development/python-modules/pip/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/pip/default.nix b/pkgs/development/python-modules/pip/default.nix
index 9956b6038d14..c2d7f4968c77 100644
--- a/pkgs/development/python-modules/pip/default.nix
+++ b/pkgs/development/python-modules/pip/default.nix
@@ -2,6 +2,7 @@
 , buildPythonPackage
 , bootstrapped-pip
 , fetchFromGitHub
+, setuptools
 , mock
 , scripttest
 , virtualenv
@@ -26,6 +27,11 @@ buildPythonPackage rec {
   };
 
   nativeBuildInputs = [ bootstrapped-pip ];
+  propagatedBuildInputs = [
+    # vendored pep517 uses it to parse wheels:
+    #   https://github.com/NixOS/nixpkgs/pull/185815#issuecomment-1247660712
+    setuptools
+  ];
 
   # pip detects that we already have bootstrapped_pip "installed", so we need
   # to force it a little.
