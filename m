From: "Peter Pentchev" <roam@ringlet.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tox: drop toml, use tomli for Python < 3.11
Date: Sun, 02 Oct 2022 02:30:11 +0000
Message-ID: <194020.patch.3f89c66026d1@nixpkgs.nixlore.dev>
In-Reply-To: <194020@nixpkgs.nixlore.dev>
References: <194020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194020/commits/3f89c66026d150be199763c6070bf5f2287b034a
X-GitHub-Login: ppentchev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In version 3.26.0, the tox package switched from using the toml library to
using either tomli or the Python 3.11 built-in tomllib one; see e.g.
https://github.com/tox-dev/tox/commit/6b76e18fcaa7c9610b642555bcb94aab1d37f2b3

For an example of Tox failing when trying to parse a pyproject.toml file
without this change, see the tox-delay.nix file at
https://gitlab.com/ppentchev/utf8-locale/-/commit/fb25e83decb3e349fcced0c368cd25e70c263f2b
(passing --arg pkgs 'import <nixpkgs> {}' to nix-shell)
---
 pkgs/development/python-modules/tox/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tox/default.nix b/pkgs/development/python-modules/tox/default.nix
index ea14b92abf5c..574fe0ebb220 100644
--- a/pkgs/development/python-modules/tox/default.nix
+++ b/pkgs/development/python-modules/tox/default.nix
@@ -4,10 +4,11 @@
 , packaging
 , pluggy
 , py
+, python
 , six
 , virtualenv
 , setuptools-scm
-, toml
+, tomli
 , filelock
 }:
 
@@ -16,7 +17,8 @@ buildPythonPackage rec {
   version = "3.26.0";
 
   buildInputs = [ setuptools-scm ];
-  propagatedBuildInputs = [ packaging pluggy py six virtualenv toml filelock ];
+  propagatedBuildInputs = [ packaging pluggy py six virtualenv filelock ]
+    ++ lib.optionals (python.pythonOlder "3.11") [ tomli ];
 
   doCheck = false;
 
