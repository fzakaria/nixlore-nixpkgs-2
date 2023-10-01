From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] arjun: disable check phase
Date: Sun, 01 Oct 2023 06:20:33 +0000
Message-ID: <258344.patch.fc61a7ce351b@nixpkgs.nixlore.dev>
In-Reply-To: <258344@nixpkgs.nixlore.dev>
References: <258344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258344/commits/fc61a7ce351b6966be7ed5fffb7ade2f1adde810
X-GitHub-Login: octodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arjun/package.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ar/arjun/package.nix b/pkgs/by-name/ar/arjun/package.nix
index 5676a0907e22..96854180b86d 100644
--- a/pkgs/by-name/ar/arjun/package.nix
+++ b/pkgs/by-name/ar/arjun/package.nix
@@ -11,13 +11,13 @@ python3.pkgs.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "s0md3v";
     repo = "Arjun";
-    rev = version;
+    rev = "refs/tags/${version});
     hash = "sha256-YxfUlD7aBwoYYsZE0zTZxoXg1TgU2yT1V+mglmsXtlo=";
   };
 
-  nativeBuildInputs = [
-    python3.pkgs.setuptools
-    python3.pkgs.wheel
+  nativeBuildInputs = with python3.pkgs; [
+    setuptools
+    wheel
   ];
 
   propagatedBuildInputs = with python3.pkgs; [
@@ -25,12 +25,17 @@ python3.pkgs.buildPythonApplication rec {
     dicttoxml
   ];
 
-  pythonImportsCheck = [ "arjun" ];
+  # Project has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "arjun"
+  ];
 
   meta = with lib; {
     description = "HTTP parameter discovery suite";
     homepage = "https://github.com/s0md3v/Arjun";
-    changelog = "https://github.com/s0md3v/Arjun/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/s0md3v/Arjun/blob/${version}/CHANGELOG.md";
     license = licenses.gpl3Only;
     maintainers = with maintainers; [ octodi ];
     mainProgram = "arjun";
