From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python310Packages.mediate: init at 0.1.7
Date: Sat, 31 Dec 2022 22:20:44 +0000
Message-ID: <208550.patch.c5447957105a@nixpkgs.nixlore.dev>
In-Reply-To: <208550@nixpkgs.nixlore.dev>
References: <208550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208550/commits/c5447957105af351a03b6c5ea7ea44837977ef11
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mediate/default.nix        | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/mediate/default.nix

diff --git a/pkgs/development/python-modules/mediate/default.nix b/pkgs/development/python-modules/mediate/default.nix
new file mode 100644
index 000000000000..6cf41cc398ac
--- /dev/null
+++ b/pkgs/development/python-modules/mediate/default.nix
@@ -0,0 +1,35 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, pytestCheckHook
+, roster
+}:
+
+buildPythonPackage rec {
+  pname = "mediate";
+  version = "0.1.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-IgDcOY5rzXqyUpUsrFJH5D8iFJO+6mCpzzZv8stSBRc=";
+  };
+
+  propagatedBuildInputs = [
+    roster
+  ];
+
+  checkInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "mediate"
+  ];
+
+  meta = with lib; {
+    description = "Middleware for every occasion";
+    homepage = "https://github.com/tombulled/middleware";
+    license = licenses.mit;
+    maintainers = with maintainers; [ onny ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 734040a5fc3d..b1ba340964cd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5697,6 +5697,8 @@ self: super: with self; {
 
   mediapy = callPackage ../development/python-modules/mediapy { };
 
+  mediate = callPackage ../development/python-modules/mediate { };
+
   meilisearch = callPackage ../development/python-modules/meilisearch { };
 
   meinheld = callPackage ../development/python-modules/meinheld { };
