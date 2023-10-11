From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.pysmartdl: refactor
Date: Wed, 11 Oct 2023 03:45:15 +0000
Message-ID: <260345.patch.ba4578ecd4bd@nixpkgs.nixlore.dev>
In-Reply-To: <260345@nixpkgs.nixlore.dev>
References: <260345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260345/commits/ba4578ecd4bd73ae746b53feff3d03c042ef7c01
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysmartdl/default.nix      | 40 ++++++++++++++++---
 1 file changed, 34 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pysmartdl/default.nix b/pkgs/development/python-modules/pysmartdl/default.nix
index f192f1cdd8fa..b5c052bdfaa7 100644
--- a/pkgs/development/python-modules/pysmartdl/default.nix
+++ b/pkgs/development/python-modules/pysmartdl/default.nix
@@ -1,25 +1,53 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+, setuptools
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
   pname = "pysmartdl";
   version = "1.3.4";
-  src = fetchFromGitHub ({
+  pyproject = true;
+
+  src = fetchFromGitHub {
     owner = "iTaybb";
-    repo = pname;
-    rev = "b93df794e1e60017c42d9520ac097b6fd38c2e8b";
+    repo = "pySmartDL";
+    rev = "refs/tags/v${version}";
     hash = "sha256-Etyv3xCB1cGozWDsskygwcTHJfC+V5hvqBNQAF8SIMM=";
-  });
+  };
+
+  nativeBuildInputs = [
+    setuptools
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # touch the network
+    "test_basic_auth"
+    "test_custom_headers"
+    "test_download"
+    "test_hash"
+    "test_mirrors"
+    "test_pause_unpause"
+    "test_speed_limiting"
+    "test_stop"
+    "test_timeout"
+    "test_unicode"
+  ];
 
-  doCheck = false;
+  pythonImportsCheck = [
+    "pySmartDL"
+  ];
 
   meta = with lib; {
     homepage = "https://github.com/iTaybb/pySmartDL";
     description = "A Smart Download Manager for Python";
+    changelog = "https://github.com/iTaybb/pySmartDL/blob/${src.rev}/ChangeLog.txt";
     license = licenses.unlicense;
-    platforms = platforms.linux;
     maintainers = with maintainers; [ ];
   };
 }
