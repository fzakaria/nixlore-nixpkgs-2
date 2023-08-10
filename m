From: "Grace Dinh" <git@contact.dinh.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] iso639-lang: init at 2.1.0
Date: Thu, 10 Aug 2023 00:48:11 +0000
Message-ID: <248245.patch.5cff2a498374@nixpkgs.nixlore.dev>
In-Reply-To: <248245@nixpkgs.nixlore.dev>
References: <248245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248245/commits/5cff2a498374a3c1756e2472c62d615dc6679ca4
X-GitHub-Login: gdinh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/iso639-lang/default.nix    | 20 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/python-modules/iso639-lang/default.nix

diff --git a/pkgs/development/python-modules/iso639-lang/default.nix b/pkgs/development/python-modules/iso639-lang/default.nix
new file mode 100644
index 000000000000..19a2f5141c8e
--- /dev/null
+++ b/pkgs/development/python-modules/iso639-lang/default.nix
@@ -0,0 +1,20 @@
+{ lib, fetchPypi, buildPythonPackage, setuptools }:
+
+buildPythonPackage rec {
+  pname = "iso639-lang";
+  version = "2.1.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-hFjktFv/bo1Emvw1/5tarvuVRAD+k6OfccN+W3ZumFY=";
+  };
+
+  propagatedBuildInputs = [ setuptools ];
+
+  meta = with lib; {
+    homepage = "https://github.com/LBeaudoux/iso639";
+    description = "A lightweight Python library for the ISO 639 standard";
+    license = licenses.mit;
+    maintainers = with maintainers; [ gdinh ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a4c23b75973b..1bca29094a98 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5047,6 +5047,8 @@ self: super: with self; {
 
   iso4217 = callPackage ../development/python-modules/iso4217 { };
 
+  iso639-lang = callPackage ../development/python-modules/iso639-lang { };
+
   iso8601 = callPackage ../development/python-modules/iso8601 { };
 
   isodate = callPackage ../development/python-modules/isodate { };
