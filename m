From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.csv2md: init at 1.1.1
Date: Fri, 09 Jun 2023 19:37:28 +0000
Message-ID: <236913.patch.a6b892a57537@nixpkgs.nixlore.dev>
In-Reply-To: <236913@nixpkgs.nixlore.dev>
References: <236913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236913/commits/a6b892a5753703bfde9efe55bdd4c7b50e88be65
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/csv2md/default.nix         | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/csv2md/default.nix

diff --git a/pkgs/development/python-modules/csv2md/default.nix b/pkgs/development/python-modules/csv2md/default.nix
new file mode 100644
index 000000000000..74b1c0071034
--- /dev/null
+++ b/pkgs/development/python-modules/csv2md/default.nix
@@ -0,0 +1,24 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+}:
+
+buildPythonPackage rec {
+  pname = "csv2md";
+  version = "1.1.1";
+
+  src = fetchFromGitHub {
+    owner = "lzakharov";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-fyXM88hawO6Q9pwMgVtjXaPVEaP36TOmoYL0c7RFDZ4=";
+  };
+
+  meta = {
+    homepage = "https://github.com/lzakharov/csv2md";
+    description = "Command line tool for converting CSV files into Markdown tables.";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.matthewcroughan ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c394e42aada2..5c63ac38c693 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2214,6 +2214,8 @@ self: super: with self; {
 
   csvw = callPackage ../development/python-modules/csvw { };
 
+  csv2md = callPackage ../development/python-modules/csv2md { };
+
   ctap-keyring-device = callPackage ../development/python-modules/ctap-keyring-device { };
 
   cu2qu = callPackage ../development/python-modules/cu2qu { };
