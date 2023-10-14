From: "haras" <social@hrvojej.anonaddy.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/32] fonts
Date: Sat, 14 Oct 2023 00:13:37 +0000
Message-ID: <260968.patch.3c8bab6701c0@nixpkgs.nixlore.dev>
In-Reply-To: <260968@nixpkgs.nixlore.dev>
References: <260968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260968/commits/3c8bab6701c055894af78176c4fc33487bb22268
X-GitHub-Login: haras-unicorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fonts/default.nix          | 19 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 21 insertions(+)
 create mode 100644 pkgs/development/python-modules/fonts/default.nix

diff --git a/pkgs/development/python-modules/fonts/default.nix b/pkgs/development/python-modules/fonts/default.nix
new file mode 100644
index 000000000000..f687f9c4b13b
--- /dev/null
+++ b/pkgs/development/python-modules/fonts/default.nix
@@ -0,0 +1,19 @@
+{ buildPythonPackage, fetchPypi }:
+
+buildPythonPackage rec {
+  pname = "fonts";
+  version = "0.0.3";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-xiZlW3WmBxXhGOROJwZW/SL9j1QlKQH/br8TCK0BxAU=";
+  };
+
+  # TODO FIXME
+  doCheck = false;
+
+  meta = {
+    description = "A Python framework for distributing and managing fonts.";
+    homepage = "https://github.com/pimoroni/fonts-python";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 051dfb1d94d8..e86e49697d14 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4196,6 +4196,8 @@ self: super: with self; {
 
   glyphslib = callPackage ../development/python-modules/glyphslib { };
 
+  fonts = callPackage ../development/python-modules/fonts { };
+
   foobot-async = callPackage ../development/python-modules/foobot-async { };
 
   foolscap = callPackage ../development/python-modules/foolscap { };
