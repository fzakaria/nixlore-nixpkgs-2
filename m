From: "critbase" <12738442+critbase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] requests-http-signature: fix error in tests
Date: Wed, 28 Apr 2021 06:50:46 +0000
Message-ID: <120987.patch.2fb0413bd085@nixpkgs.nixlore.dev>
In-Reply-To: <120987@nixpkgs.nixlore.dev>
References: <120987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120987/commits/2fb0413bd0856b41d8149100490597880dd7f4a5
X-GitHub-Login: critbase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the tests depend on the python package 'cryptography' being present as a dependency. Additionally, cryptography is necessary for some functionality.
---
 .../python-modules/requests-http-signature/default.nix         | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/requests-http-signature/default.nix b/pkgs/development/python-modules/requests-http-signature/default.nix
index 225a8f149e47..f4b2efbc2ba1 100644
--- a/pkgs/development/python-modules/requests-http-signature/default.nix
+++ b/pkgs/development/python-modules/requests-http-signature/default.nix
@@ -2,6 +2,7 @@
 , buildPythonPackage
 , fetchFromGitHub
 , requests
+, cryptography
 , python
 }:
 
@@ -17,7 +18,7 @@ buildPythonPackage rec {
     sha256 = "0y96wsbci296m1rcxx0ybx8r44rdvyb59p1jl27p7rgz7isr3kx1";
   };
 
-  propagatedBuildInputs = [ requests ];
+  propagatedBuildInputs = [ requests cryptography ];
 
   checkPhase = ''
     ${python.interpreter} test/test.py
