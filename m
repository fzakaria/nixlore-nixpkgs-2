From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.material-color-utilities: init at 0.1.5
Date: Mon, 06 Mar 2023 03:19:59 +0000
Message-ID: <219792.patch.2ddd3e3b9f78@nixpkgs.nixlore.dev>
In-Reply-To: <219792@nixpkgs.nixlore.dev>
References: <219792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219792/commits/2ddd3e3b9f7834afb8644147a20a231c226d0922
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../material-color-utilities/default.nix      | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/material-color-utilities/default.nix

diff --git a/pkgs/development/python-modules/material-color-utilities/default.nix b/pkgs/development/python-modules/material-color-utilities/default.nix
new file mode 100644
index 000000000000..52e873570b92
--- /dev/null
+++ b/pkgs/development/python-modules/material-color-utilities/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, poetry-core
+, pillow
+, regex
+,
+}:
+buildPythonPackage rec {
+  pname = "material-color-utilities";
+  version = "0.1.5";
+
+  src = fetchPypi {
+    pname = "${pname}-python";
+    inherit version;
+    sha256 = "sha256-PG8C585wWViFRHve83z3b9NijHyV+iGY2BdMJpyVH64=";
+  };
+
+  buildInputs = [ poetry-core ];
+  propagatedBuildInputs = [ pillow regex ];
+
+  meta = with lib; {
+    description = "Python port of material-color-utilities used for Material You colors";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ getchoo ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 21e75c132962..09bf55417881 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5793,6 +5793,8 @@ self: super: with self; {
 
   matchpy = callPackage ../development/python-modules/matchpy { };
 
+  material-color-utilities = callPackage ../development/python-modules/material-color-utilities { };
+
   mathlibtools = callPackage ../development/python-modules/mathlibtools { };
 
   matlink-gpapi = callPackage ../development/python-modules/matlink-gpapi { };
