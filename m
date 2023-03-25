From: "stevan" <stevan@dedovic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] python310Packages.pnoise: init at 0.2.0
Date: Sat, 25 Mar 2023 09:48:25 +0000
Message-ID: <223031.patch.4e36bf28b4be@nixpkgs.nixlore.dev>
In-Reply-To: <223031@nixpkgs.nixlore.dev>
References: <223031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223031/commits/4e36bf28b4bed6e96b3f7d68c449af38ad59bbbe
X-GitHub-Login: sdedovic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pnoise/default.nix         | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/pnoise/default.nix

diff --git a/pkgs/development/python-modules/pnoise/default.nix b/pkgs/development/python-modules/pnoise/default.nix
new file mode 100644
index 000000000000..9b4983b9d80d
--- /dev/null
+++ b/pkgs/development/python-modules/pnoise/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, numpy
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  version = "0.2.0";
+  pname = "pnoise";
+
+  src = fetchFromGitHub {
+    owner = "plottertools";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-JwWzLvgCNSLRs/ToZNFH6fN6VLEsQTmsgxxkugwjA9k=";
+  };
+
+  propagatedBuildInputs = [ numpy ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+  pythonImportsCheck = [ "pnoise" ];
+
+  meta = with lib; {
+    description = "pnoise is a pure-Python, Numpy-based, vectorized port of Processing's noise() function";
+    homepage = "https://github.com/plottertools/pnoise";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ sdedovic ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7351988a0fcb..033f0839e681 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9340,6 +9340,8 @@ self: super: with self; {
 
   pnglatex = callPackage ../development/python-modules/pnglatex { };
 
+  pnoise = callPackage ../development/python-modules/pnoise { };
+
   pocket = callPackage ../development/python-modules/pocket { };
 
   podcastparser = callPackage ../development/python-modules/podcastparser { };
