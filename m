From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylint: Move toml to propagatedBuildInputs
Date: Sat, 04 Jul 2020 21:27:50 +0000
Message-ID: <92297.patch.8c80751b65be@nixpkgs.nixlore.dev>
In-Reply-To: <92297@nixpkgs.nixlore.dev>
References: <92297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92297/commits/8c80751b65be0cc9cbf737765ea2191ccb6fcd6b
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise pylint doesn’t run at all:

$ nix-shell --pure -p python3Packages.pylint --run 'pylint --help'
Traceback (most recent call last):
  …
  File "/nix/store/bl24al9s9pckbqyf54p8yqfig4l17ar6-python3.8-pylint-2.5.2/lib/python3.8/site-packages/pylint/config.py", line 54, in <module>
    import toml
ModuleNotFoundError: No module named 'toml'

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 pkgs/development/python-modules/pylint/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylint/default.nix b/pkgs/development/python-modules/pylint/default.nix
index 1986dd4936c1..ccb764398165 100644
--- a/pkgs/development/python-modules/pylint/default.nix
+++ b/pkgs/development/python-modules/pylint/default.nix
@@ -12,11 +12,11 @@ buildPythonPackage rec {
     sha256 = "b95e31850f3af163c2283ed40432f053acbc8fc6eba6a069cb518d9dbf71848c";
   };
 
-  nativeBuildInputs = [ pytestrunner toml ];
+  nativeBuildInputs = [ pytestrunner ];
 
   checkInputs = [ pytestCheckHook pytest-benchmark ];
 
-  propagatedBuildInputs = [ astroid isort mccabe ];
+  propagatedBuildInputs = [ astroid isort mccabe toml ];
 
   postPatch = lib.optionalString stdenv.isDarwin ''
     # Remove broken darwin test
