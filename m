From: "Alexander Nortung" <alex_nortung@live.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.text2digits: init at 0.1.0
Date: Tue, 04 Oct 2022 22:21:05 +0000
Message-ID: <194502.patch.3c975ea4b714@nixpkgs.nixlore.dev>
In-Reply-To: <194502@nixpkgs.nixlore.dev>
References: <194502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194502/commits/3c975ea4b714865e2e8560509cb5467c2230c966
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/text2digits/default.nix    | 19 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/development/python-modules/text2digits/default.nix

diff --git a/pkgs/development/python-modules/text2digits/default.nix b/pkgs/development/python-modules/text2digits/default.nix
new file mode 100644
index 000000000000..79c4ec582696
--- /dev/null
+++ b/pkgs/development/python-modules/text2digits/default.nix
@@ -0,0 +1,19 @@
+{ lib, buildPythonPackage, fetchPypi }:
+
+buildPythonPackage rec {
+  pname = "text2digits";
+  version = "0.1.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-oB2NyNVxediIulid9A4Ccw878t2JKrIsN1OOR5lyi7I=";
+  };
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = ''Converts text such as "twenty three" to number/digit "23" in any sentence'';
+    homepage = "https://github.com/ShailChoksi/text2digits";
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 98e7c6c5f273..1683b28fca99 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10963,6 +10963,8 @@ in {
 
   testfixtures = callPackage ../development/python-modules/testfixtures { };
 
+  text2digits = callPackage ../development/python-modules/text2digits { };
+
   textfsm = callPackage ../development/python-modules/textfsm { };
 
   textile = callPackage ../development/python-modules/textile { };
