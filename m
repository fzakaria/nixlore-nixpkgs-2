From: "Emil \"AngryAnt\" Johansen" <git@eej.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.sv-ttk: init at 2.4.5
Date: Sat, 03 Jun 2023 17:28:45 +0000
Message-ID: <235803.patch.0ce8040f6b55@nixpkgs.nixlore.dev>
In-Reply-To: <235803@nixpkgs.nixlore.dev>
References: <235803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235803/commits/0ce8040f6b55388b621b69a93077a0af79ea5349
X-GitHub-Login: AngryAnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sv-ttk/default.nix         | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/python-modules/sv-ttk/default.nix

diff --git a/pkgs/development/python-modules/sv-ttk/default.nix b/pkgs/development/python-modules/sv-ttk/default.nix
new file mode 100644
index 000000000000..d1ad6e9699d1
--- /dev/null
+++ b/pkgs/development/python-modules/sv-ttk/default.nix
@@ -0,0 +1,27 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+}:
+buildPythonPackage rec {
+  pname = "sv-ttk";
+  version = "2.4.5";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "sv_ttk";
+    hash = "sha256-ysRhRxrml+wmluH8F5AE7vZYXrTNUg5ZzI+26jwpOpc=";
+  };
+
+  # No tests available
+  doCheck = false;
+  pythonImportsCheck = [ "sv_ttk" ];
+
+  meta = with lib; {
+    description = "A gorgeous theme for Tkinter/ttk, based on the Sun Valley visual style";
+    homepage = "https://github.com/rdbende/Sun-Valley-ttk-theme";
+    changelog = "https://github.com/rdbende/Sun-Valley-ttk-theme/releases";
+    license = licenses.mit;
+    maintainers = with maintainers; [ AngryAnt ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 77cc4ad2c095..3436773b3daa 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11778,6 +11778,8 @@ self: super: with self; {
 
   svgwrite = callPackage ../development/python-modules/svgwrite { };
 
+  sv-ttk = callPackage ../development/python-modules/sv-ttk { };
+
   swagger-spec-validator = callPackage ../development/python-modules/swagger-spec-validator { };
 
   swagger-ui-bundle = callPackage ../development/python-modules/swagger-ui-bundle { };
