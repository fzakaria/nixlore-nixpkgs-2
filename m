From: "Sylvain Fankhauser" <sephi@fhtagn.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] python3Packages.l18n: init at 2021.3
Date: Mon, 27 Feb 2023 10:18:30 +0000
Message-ID: <218587.patch.11019dc245a3@nixpkgs.nixlore.dev>
In-Reply-To: <218587@nixpkgs.nixlore.dev>
References: <218587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218587/commits/11019dc245a39faedebefd2137945716d3667c09
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/l18n/default.nix           | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/l18n/default.nix

diff --git a/pkgs/development/python-modules/l18n/default.nix b/pkgs/development/python-modules/l18n/default.nix
new file mode 100644
index 000000000000..61ac6fa3ff1c
--- /dev/null
+++ b/pkgs/development/python-modules/l18n/default.nix
@@ -0,0 +1,30 @@
+{ buildPythonPackage
+, django
+, fetchFromGitHub
+, fetchPypi
+, lib
+, pytz
+, six
+}:
+
+buildPythonPackage rec {
+  pname = "l18n";
+  version = "2021.3";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-GVbokNZz0XE1zCCRMlPBVPa8HAAmbCK31QPMGlpC2Eg=";
+  };
+
+  propagatedBuildInputs = [ pytz six ];
+
+  pythonImportsCheck = [ "l18n" ];
+
+  meta = with lib; {
+    description = "Locale internationalization package";
+    homepage = "https://github.com/tkhyn/l18n";
+    changelog = "https://github.com/tkhyn/l18n/blob/${version}/CHANGES.rst";
+    license = licenses.mit;
+    maintainers = with maintainers; [ sephi ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 982993fe505c..300013d2e4fa 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5297,6 +5297,8 @@ self: super: with self; {
 
   kubernetes = callPackage ../development/python-modules/kubernetes { };
 
+  l18n = callPackage ../development/python-modules/l18n { };
+
   labelbox = callPackage ../development/python-modules/labelbox { };
 
   labgrid = callPackage ../development/python-modules/labgrid { };
