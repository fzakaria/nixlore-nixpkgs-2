From: "Selmer443" <93581805+Selmer443@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mov-cli: unstable-2022-06-30 -> 1.3.8
Date: Thu, 04 May 2023 07:33:46 +0000
Message-ID: <229837.patch.0a652e0139c0@nixpkgs.nixlore.dev>
In-Reply-To: <229837@nixpkgs.nixlore.dev>
References: <229837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229837/commits/0a652e0139c02acbdbcd0d372e401c8b8300a55c
X-GitHub-Login: overtoneblue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mov-cli/default.nix | 83 ++++++++++++++-------
 1 file changed, 54 insertions(+), 29 deletions(-)

diff --git a/pkgs/applications/video/mov-cli/default.nix b/pkgs/applications/video/mov-cli/default.nix
index 35789cb395f3..efd24064f60b 100644
--- a/pkgs/applications/video/mov-cli/default.nix
+++ b/pkgs/applications/video/mov-cli/default.nix
@@ -1,29 +1,54 @@
-{ lib
-, python3
-, fetchFromGitHub
-}:
-
-python3.pkgs.buildPythonPackage rec {
-  pname = "mov-cli";
-  version = "unstable-2022-06-30";
-
-  src = fetchFromGitHub {
-    owner = "mov-cli";
-    repo = "mov-cli";
-    rev = "b89e807e8ffc830b0b18c8e98712441c03774b8e";
-    sha256 = "sha256-D+OeXcLdkbG4ASbPQYIWf7J1CRZ9jH3UXxfTL4WleY0=";
-  };
-
-  propagatedBuildInputs = with python3.pkgs; [ setuptools httpx click beautifulsoup4 colorama ];
-
-  postPatch = ''
-    substituteInPlace setup.py --replace "bs4" "beautifulsoup4"
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/mov-cli/mov-cli";
-    description = "A cli tool to browse and watch movies";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ baitinq ];
-  };
-}
+{
+  lib,
+  pkgs,
+  python3,
+  fetchFromGitHub,
+  fetchPypi,
+}: let
+  my-python-packages = [
+    (
+      python3.pkgs.buildPythonPackage rec {
+        pname = "krfzf_py";
+        version = "0.0.4";
+        src = fetchPypi {
+          inherit pname version;
+          sha256 = "sha256-W0wpR1/HRrtYC3vqEwh+Jwkgwnfa49LCFIArOXaSPCE=";
+        };
+      }
+    )
+  ];
+in
+  python3.pkgs.buildPythonPackage rec {
+    pname = "mov-cli";
+    version = "1.3.8";
+    format = "pyproject";
+    src = fetchFromGitHub {
+      owner = "mov-cli";
+      repo = "mov-cli";
+      rev = "6d05915c4ce152344ed2a364adfd225e592c8a01";
+      sha256 = "sha256-Eo1Izb++lTjksjMPmV1dA2mee7I4lVdKBBIBcxXZreE=";
+    };
+    propagatedBuildInputs = [
+      pkgs.python310Packages.poetry-core
+      pkgs.python310Packages.pycryptodome
+      pkgs.python310Packages.lxml
+      pkgs.python310Packages.six
+      pkgs.python310Packages.beautifulsoup4
+      pkgs.python310Packages.tldextract
+      (pkgs.python310Packages.httpx.overrideAttrs (old: {
+        src = fetchFromGitHub {
+          owner = "encode";
+          repo = "httpx";
+          rev = "refs/tags/0.24.0";
+          hash = "sha256-eLCqmYKfBZXCQvFFh5kGoO91rtsvjbydZhPNtjL3Zaw=";
+        };
+      }))
+      my-python-packages
+    ];
+    meta = with lib; {
+      homepage = "https://github.com/mov-cli/mov-cli";
+      description = "A cli tool to browse and watch movies";
+      license = licenses.gpl3Only;
+      maintainers = with maintainers; [Selmer443 NotAShelf];
+    };
+  }
