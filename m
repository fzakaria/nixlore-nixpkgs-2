From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python: set also sys._base_executable as venv uses it
Date: Wed, 23 Aug 2023 09:21:52 +0000
Message-ID: <250935.patch.08a3497b5905@nixpkgs.nixlore.dev>
In-Reply-To: <250935@nixpkgs.nixlore.dev>
References: <250935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250935/commits/08a3497b59051c2839c8ced79d39687b8485ab26
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/python/cpython/blob/31b61d19abcc63aa28625a31ed75411948fc1e7e/Lib/venv/__init__.py#L130
---
 pkgs/development/interpreters/python/sitecustomize.py | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/sitecustomize.py b/pkgs/development/interpreters/python/sitecustomize.py
index d79a4696d8eaa..162d348d4cc65 100644
--- a/pkgs/development/interpreters/python/sitecustomize.py
+++ b/pkgs/development/interpreters/python/sitecustomize.py
@@ -21,7 +21,7 @@ paths = os.environ.pop('NIX_PYTHONPATH', None)
 if paths:
     functools.reduce(lambda k, p: site.addsitedir(p, k), paths.split(':'), site._init_pathinfo())
 
-# Check whether we are in a venv or virtualenv. 
+# Check whether we are in a venv or virtualenv.
 # For Python 3 we check whether our `base_prefix` is different from our current `prefix`.
 # For Python 2 we check whether the non-standard `real_prefix` is set.
 # https://stackoverflow.com/questions/1871549/determine-if-python-is-running-inside-virtualenv
@@ -33,6 +33,7 @@ if not in_venv:
 
     if 'PYTHONEXECUTABLE' not in os.environ and executable is not None:
         sys.executable = executable
+        sys._base_executable = executable
     if prefix is not None:
         # Sysconfig does not like it when sys.prefix is set to None
         sys.prefix = sys.exec_prefix = prefix
