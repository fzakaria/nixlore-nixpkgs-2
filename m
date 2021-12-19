From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] pythonPackages.timetagger: Add test inputs
Date: Sun, 19 Dec 2021 20:47:46 +0000
Message-ID: <151364.patch.6304e619bca3@nixpkgs.nixlore.dev>
In-Reply-To: <151364@nixpkgs.nixlore.dev>
References: <151364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151364/commits/6304e619bca38074a1933a62993a87dee1df226f
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
Suggested-by: Joachim Ernst <mail-maintainer@0x4A6F.dev>
---
 .../python-modules/timetagger/default.nix           | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/timetagger/default.nix b/pkgs/development/python-modules/timetagger/default.nix
index b83b287782a1..c437dcaa9865 100644
--- a/pkgs/development/python-modules/timetagger/default.nix
+++ b/pkgs/development/python-modules/timetagger/default.nix
@@ -1,6 +1,8 @@
 { lib
 , python3Packages
 , fetchFromGitHub
+, pytestCheckHook
+, requests
 }:
 
 python3Packages.buildPythonPackage rec {
@@ -21,7 +23,16 @@ python3Packages.buildPythonPackage rec {
     maintainers = with maintainers; [ matthiasbeyer ];
   };
 
-  doCheck = false;
+  checkInputs = [
+    pytestCheckHook
+    requests
+  ];
+
+  preCheck = ''
+    # https://github.com/NixOS/nixpkgs/issues/12591
+    mkdir -p check-phase
+    export HOME=$(pwd)/check-phase
+  '';
 
   propagatedBuildInputs = with python3Packages; [
     asgineer
