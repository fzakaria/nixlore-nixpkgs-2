From: "stevan" <stevan@dedovic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] python310Packages.ink-extensions: init at 1.2.0
Date: Sat, 25 Mar 2023 09:48:26 +0000
Message-ID: <223031.patch.38c85a6e59ad@nixpkgs.nixlore.dev>
In-Reply-To: <223031@nixpkgs.nixlore.dev>
References: <223031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223031/commits/38c85a6e59addacf05f860ad197492169184f6a0
X-GitHub-Login: sdedovic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ink-extensions/default.nix | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/ink-extensions/default.nix

diff --git a/pkgs/development/python-modules/ink-extensions/default.nix b/pkgs/development/python-modules/ink-extensions/default.nix
new file mode 100644
index 000000000000..e2fcf17690b0
--- /dev/null
+++ b/pkgs/development/python-modules/ink-extensions/default.nix
@@ -0,0 +1,36 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, lxml
+, mock
+, pytestCheckHook
+}:
+
+buildPythonPackage rec {
+  version = "1.2.0";
+  pname = "ink-extensions";
+
+  src = fetchFromGitHub {
+    owner = "evil-mad";
+    repo = "ink_extensions";
+    rev = "v${version}";
+    sha256 = "sha256-rv+aC8YW2EUrTExRBT2PTqDWMB4EuJqBav49oERB4vo=";
+  };
+
+  propagatedBuildInputs = [ lxml ];
+
+  nativeCheckInputs = [ pytestCheckHook mock ];
+  pythonImportsCheck = [ "ink_extensions" ];
+
+  disabledTests = [
+    "test_init"
+    "test_init_w_formatter"
+  ];
+
+  meta = with lib; {
+    description = "Python dependencies for running Inkscape extensions outside of Inkscape";
+    homepage = "https://github.com/evil-mad/ink_extensions";
+    license = licenses.gpl2Only;
+    maintainers = with maintainers; [ sdedovic ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 033f0839e681..10ad4c4ecb9c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5327,6 +5327,8 @@ self: super: with self; {
 
   inkex = callPackage ../development/python-modules/inkex { };
 
+  ink-extensions = callPackage ../development/python-modules/ink-extensions { };
+
   inlinestyler = callPackage ../development/python-modules/inlinestyler { };
 
   inotify = callPackage ../development/python-modules/inotify { };
