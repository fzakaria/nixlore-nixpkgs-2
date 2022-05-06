From: "Marco A. Feliu" <marco.feliu@nianet.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dash: add test dependency
Date: Fri, 06 May 2022 17:24:01 +0000
Message-ID: <171839.patch.133513b06568@nixpkgs.nixlore.dev>
In-Reply-To: <171839@nixpkgs.nixlore.dev>
References: <171839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171839/commits/133513b065682076fe83c00458daaedeadb73a65
X-GitHub-Login: mfeliu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package could not `import yaml` during the 'pytestCheckPhase'
---
 pkgs/development/python-modules/dash/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/dash/default.nix b/pkgs/development/python-modules/dash/default.nix
index dfae5ea249d2..ffbc0341fd36 100644
--- a/pkgs/development/python-modules/dash/default.nix
+++ b/pkgs/development/python-modules/dash/default.nix
@@ -9,6 +9,7 @@
 , dash-table
 , pytest-mock
 , mock
+, pyyaml
 , pytestCheckHook
 , pythonOlder
 }:
@@ -40,6 +41,7 @@ buildPythonPackage rec {
     pytestCheckHook
     pytest-mock
     mock
+    pyyaml
   ];
 
   disabledTestPaths = [
