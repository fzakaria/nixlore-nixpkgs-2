From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3.pkgs.figcan: 0.0.4
Date: Mon, 10 Jan 2022 23:19:31 +0000
Message-ID: <154351.patch.fa92354bdec1@nixpkgs.nixlore.dev>
In-Reply-To: <154351@nixpkgs.nixlore.dev>
References: <154351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154351/commits/fa92354bdec1534083699380d3204d23ec700d89
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/figcan/default.nix         | 30 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/python-modules/figcan/default.nix

diff --git a/pkgs/development/python-modules/figcan/default.nix b/pkgs/development/python-modules/figcan/default.nix
new file mode 100644
index 000000000000..bf43acadde0b
--- /dev/null
+++ b/pkgs/development/python-modules/figcan/default.nix
@@ -0,0 +1,30 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+}:
+
+buildPythonPackage rec {
+  pname = "figcan";
+  version = "0.0.4";
+  format = "wheel";
+
+  src = fetchPypi {
+    inherit pname version;
+    format = "wheel";
+    sha256 = "WPOMIfIUzF4m1jE5HCGf6+llAtv0OJIRFF7mmkS8Xr4=";
+  };
+
+  # Tests not part of the wheel.
+  doCheck = false;
+
+  pythonImportsChecks = [
+    "figcan"
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/shoppimon/figcan";
+    description = "Minimalistic Configuration Handling Library";
+    maintainers = with maintainers; [ jtojnar ];
+    license = licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 55462c867ec9..c257a60d9ee8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2797,6 +2797,8 @@ in {
 
   fields = callPackage ../development/python-modules/fields { };
 
+  figcan = callPackage ../development/python-modules/figcan { };
+
   filebrowser_safe = callPackage ../development/python-modules/filebrowser_safe { };
 
   filebytes = callPackage ../development/python-modules/filebytes { };
