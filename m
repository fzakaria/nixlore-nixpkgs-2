From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.scancode-toolkit: use prePythonImportsCheck
Date: Fri, 23 Apr 2021 05:36:19 +0000
Message-ID: <120300.patch.ce5945922677@nixpkgs.nixlore.dev>
In-Reply-To: <120300@nixpkgs.nixlore.dev>
References: <120300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120300/commits/ce594592267764cfe1eafd190a258d08337e36a7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/scancode-toolkit/default.nix            | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/scancode-toolkit/default.nix b/pkgs/development/python-modules/scancode-toolkit/default.nix
index f27a2d40bf3d..fadfae96658c 100644
--- a/pkgs/development/python-modules/scancode-toolkit/default.nix
+++ b/pkgs/development/python-modules/scancode-toolkit/default.nix
@@ -100,12 +100,13 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  # Importing scancode needs a writeable home, and preCheck happens in between
-  # pythonImportsCheckPhase and pytestCheckPhase.
-  postInstall = ''
+  # Importing scancode needs a writeable home
+  prePythonImportsCheck = ''
     export HOME=$(mktemp -d)
   '';
 
+  preCheck = prePythonImportsCheck;
+
   pythonImportsCheck = [
     "scancode"
   ];
