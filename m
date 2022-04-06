From: "Flakebi" <flakebi@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yq: fix build
Date: Wed, 06 Apr 2022 21:33:37 +0000
Message-ID: <167593.patch.0d1b2f24c172@nixpkgs.nixlore.dev>
In-Reply-To: <167593@nixpkgs.nixlore.dev>
References: <167593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167593/commits/0d1b2f24c172a1ae4529cbc9a8342f80099a4835
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yq/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/yq/default.nix b/pkgs/development/python-modules/yq/default.nix
index 5bcbf24dc302..b5e133f8374d 100644
--- a/pkgs/development/python-modules/yq/default.nix
+++ b/pkgs/development/python-modules/yq/default.nix
@@ -6,6 +6,7 @@
 , pyyaml
 , xmltodict
 , jq
+, setuptools-scm
 , pytestCheckHook
 }:
 
@@ -30,6 +31,10 @@ buildPythonPackage rec {
       --replace "expect_exit_codes={0} if sys.stdin.isatty() else {2}" "expect_exit_codes={0}"
   '';
 
+  nativeBuildInputs = [
+    setuptools-scm
+  ];
+
   propagatedBuildInputs = [
     pyyaml
     xmltodict
