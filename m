From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] python3Packages.adapt-parser: init at 1.0.0
Date: Thu, 24 Feb 2022 00:29:23 +0000
Message-ID: <161596.patch.7c36bf4de5aa@nixpkgs.nixlore.dev>
In-Reply-To: <161596@nixpkgs.nixlore.dev>
References: <161596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161596/commits/7c36bf4de5aac875ec28251728bd71f9e3f99726
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/adapt-parser/default.nix   | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/adapt-parser/default.nix

diff --git a/pkgs/development/python-modules/adapt-parser/default.nix b/pkgs/development/python-modules/adapt-parser/default.nix
new file mode 100644
index 000000000000..8dbc69b2e18a
--- /dev/null
+++ b/pkgs/development/python-modules/adapt-parser/default.nix
@@ -0,0 +1,45 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, six
+, pytestCheckHook
+}:
+
+let
+  pname = "adapt-parser";
+  version = "1.0.0";
+in
+buildPythonPackage {
+  inherit pname version;
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "MycroftAI";
+    repo = "adapt";
+    rev = "release/v${version}";
+    hash = "sha256-1BDVhcjgf3OTrIwwKZnFxmtUUkwhfhYc+/pElQrVips=";
+  };
+
+  propagatedBuildInputs = [
+    six
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+  pytestFlagsArray = [
+    "test/*"
+  ];
+
+  pythonImportsCheck = [
+    "adapt"
+  ];
+
+  meta = with lib; {
+    description = "Adapt Intent Parser";
+    homepage = "https://github.com/MycroftAI/adapt";
+    license = licenses.asl20;
+    maintainers = teams.mycroft.members;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3959d908d1d1..450dc1889376 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -175,6 +175,8 @@ in {
 
   adal = callPackage ../development/python-modules/adal { };
 
+  adapt-parser = callPackage ../development/python-modules/adapt-parser { };
+
   adax = callPackage ../development/python-modules/adax { };
 
   adax-local = callPackage ../development/python-modules/adax-local { };
