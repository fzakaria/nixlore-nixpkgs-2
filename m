From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.lakeside: init at 0.13
Date: Sat, 29 Apr 2023 19:38:19 +0000
Message-ID: <228974.patch.0b8ea6175296@nixpkgs.nixlore.dev>
In-Reply-To: <228974@nixpkgs.nixlore.dev>
References: <228974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228974/commits/0b8ea6175296c9fd6e2245e4d12ff05e9d33baf2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lakeside/default.nix       | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/lakeside/default.nix

diff --git a/pkgs/development/python-modules/lakeside/default.nix b/pkgs/development/python-modules/lakeside/default.nix
new file mode 100644
index 000000000000..bb33367d9647
--- /dev/null
+++ b/pkgs/development/python-modules/lakeside/default.nix
@@ -0,0 +1,44 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, protobuf
+, pycryptodome
+, pythonOlder
+, requests
+}:
+
+buildPythonPackage rec {
+  pname = "lakeside";
+  version = "0.13";
+  format = "setuptools";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "nkgilley";
+    repo = "python-lakeside";
+    rev = "refs/tags/${version}";
+    hash = "sha256-Y5g78trkwOF3jsbgTv0uVkvfB1HZN+w1T6xIorxGAhg=";
+  };
+
+  propagatedBuildInputs = [
+    protobuf
+    pycryptodome
+    requests
+  ];
+
+  # Module has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "lakeside"
+  ];
+
+  meta = with lib; {
+    description = "Library for controlling LED bulbs from Eufy";
+    homepage = "https://github.com/nkgilley/python-lakeside";
+    changelog = "https://github.com/nkgilley/python-lakeside/releases/tag/${version}";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e70923300428..9f7a503af762 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5372,6 +5372,8 @@ self: super: with self; {
 
   labmath = callPackage ../development/python-modules/labmath { };
 
+  lakeside = callPackage ../development/python-modules/lakeside { };
+
   langcodes = callPackage ../development/python-modules/langcodes { };
 
   langdetect = callPackage ../development/python-modules/langdetect { };
