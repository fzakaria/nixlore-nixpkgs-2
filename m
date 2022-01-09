From: "David Wilemski" <david@wilemski.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] csv-diff: init at 1.1
Date: Sun, 09 Jan 2022 03:40:54 +0000
Message-ID: <154099.patch.3db7d5096f93@nixpkgs.nixlore.dev>
In-Reply-To: <154099@nixpkgs.nixlore.dev>
References: <154099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154099/commits/3db7d5096f936e8edebf54d31ff15203f27bcc3a
X-GitHub-Login: davidwilemski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/csv-diff/default.nix | 35 ++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/tools/misc/csv-diff/default.nix

diff --git a/pkgs/tools/misc/csv-diff/default.nix b/pkgs/tools/misc/csv-diff/default.nix
new file mode 100644
index 000000000000..37e619abfbe3
--- /dev/null
+++ b/pkgs/tools/misc/csv-diff/default.nix
@@ -0,0 +1,35 @@
+{ lib, python3, fetchFromGitHub }:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "csv-diff";
+  version = "1.1";
+
+  src = fetchFromGitHub {
+    owner = "simonw";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-gKdVyW5LYAGfpnComGi93atHoHGYu95QchKklYLsBe0=";
+  };
+
+  # We shouldn't need pytest-runner to build or install the package given that
+  # we are using pytestCheckHook
+  postPatch = ''
+    sed -e "/pytest-runner/d" -i setup.py
+  '';
+
+  propagatedBuildInputs = with python3.pkgs; [
+    click
+    dictdiffer
+  ];
+
+  checkInputs = [
+    python3.pkgs.pytestCheckHook
+  ];
+
+  meta = with lib; {
+    description = "Python CLI tool and library for diffing CSV and JSON files";
+    homepage = "https://github.com/simonw/csv-diff";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ davidwilemski ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fe1c97840eb7..fd7498c55a75 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2704,6 +2704,8 @@ with pkgs;
 
   csv2latex = callPackage ../tools/misc/csv2latex { };
 
+  csv-diff = callPackage ../tools/misc/csv-diff { };
+
   csvs-to-sqlite = callPackage ../tools/misc/csvs-to-sqlite { };
 
   cucumber = callPackage ../development/tools/cucumber {};
