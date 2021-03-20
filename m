From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyflunearyou: switch to disabledTestPaths
Date: Sat, 20 Mar 2021 23:06:40 +0000
Message-ID: <117075.patch.2f50a9eb6129@nixpkgs.nixlore.dev>
In-Reply-To: <117075@nixpkgs.nixlore.dev>
References: <117075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117075/commits/2f50a9eb6129b3bec3bd85f0844f2de0e2f1edc5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyflunearyou/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyflunearyou/default.nix b/pkgs/development/python-modules/pyflunearyou/default.nix
index c8706760343e..3114918fbc33 100644
--- a/pkgs/development/python-modules/pyflunearyou/default.nix
+++ b/pkgs/development/python-modules/pyflunearyou/default.nix
@@ -42,9 +42,8 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  # Ignore the examples directory as the files are prefixed with test_.
-  # disabledTestFiles doesn't seem to work here
-  pytestFlagsArray = [ "--ignore examples/" ];
+  disabledTestPaths = [ "examples" ];
+
   pythonImportsCheck = [ "pyflunearyou" ];
 
   meta = with lib; {
