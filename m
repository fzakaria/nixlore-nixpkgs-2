From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.ziafont: init at 0.5
Date: Sun, 19 Mar 2023 12:54:45 +0000
Message-ID: <222012.patch.46c2b72e19ee@nixpkgs.nixlore.dev>
In-Reply-To: <222012@nixpkgs.nixlore.dev>
References: <222012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222012/commits/46c2b72e19ee08182b015bf98b89361eb8fc7b3f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ziafont/default.nix        | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/ziafont/default.nix

diff --git a/pkgs/development/python-modules/ziafont/default.nix b/pkgs/development/python-modules/ziafont/default.nix
new file mode 100644
index 000000000000..5fc1298b7907
--- /dev/null
+++ b/pkgs/development/python-modules/ziafont/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, buildPythonPackage
+, pythonOlder
+, fetchFromBitbucket
+, pytestCheckHook
+, nbval
+}:
+
+buildPythonPackage rec {
+  pname = "ziafont";
+  version = "0.5";
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromBitbucket {
+    owner = "cdelker";
+    repo = pname;
+    rev = version;
+    hash = "sha256-mTQ2yRG+E2nZ2g9eSg+XTzK8A1EgKsRfbvNO3CdYeLg=";
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    nbval
+  ];
+
+  preCheck = "rm test/manyfonts.ipynb";  # Tries to download fonts
+
+  pytestFlagsArray = [ "--nbval-lax" ];
+
+  pythonImportsCheck = [ "ziafont" ];
+
+  meta = with lib; {
+    description = "Convert TTF/OTF font glyphs to SVG paths";
+    homepage = "https://ziafont.readthedocs.io/en/latest/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ sfrijters ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a51bb2945025..0a8a300f6c4b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12938,6 +12938,8 @@ self: super: with self; {
 
   zha-quirks = callPackage ../development/python-modules/zha-quirks { };
 
+  ziafont = callPackage ../development/python-modules/ziafont { };
+
   zict = callPackage ../development/python-modules/zict { };
 
   zigpy = callPackage ../development/python-modules/zigpy { };
