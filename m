From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python310Packages.kgt: init at 0.4.7
Date: Mon, 15 Aug 2022 08:31:33 +0000
Message-ID: <186765.patch.53f26118bad7@nixpkgs.nixlore.dev>
In-Reply-To: <186765@nixpkgs.nixlore.dev>
References: <186765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186765/commits/53f26118bad760dd8a906434c1ad08208b5d151d
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kgt/default.nix            | 46 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/kgt/default.nix

diff --git a/pkgs/development/python-modules/kgt/default.nix b/pkgs/development/python-modules/kgt/default.nix
new file mode 100644
index 000000000000..8a0653922282
--- /dev/null
+++ b/pkgs/development/python-modules/kgt/default.nix
@@ -0,0 +1,46 @@
+{ lib
+, fetchurl
+, buildPythonPackage
+, cryptography
+, x21
+, tomli
+, pynacl
+, rich
+, requests
+, tomli-w
+, appdirs
+, autoPatchelfHook
+, gcc
+}:
+
+buildPythonPackage rec {
+  pname = "kgt";
+  version = "0.4.7";
+  format = "wheel";
+
+  src = fetchurl {
+    url = "https://files.pythonhosted.org/packages/c0/c5/23431d9198ff90ae8b57b84c4e12568fef5007fd614f8550529f609d8f10/kgt-0.4.7-py3-none-any.whl";
+    sha256 = "sha256-HiNbecfle2CHJsh9m9UZfgahpcghnSv0BSVQ4hlJivY=";
+  };
+
+  propagatedBuildInputs = [
+    appdirs
+    cryptography
+    pynacl
+    requests
+    rich
+    tomli
+    tomli-w
+    x21
+  ];
+
+  pythonImportsCheck = [ "kgt" ];
+
+  meta = with lib; {
+    description = "Python tools for Keygen.sh licensing";
+    homepage = "https://github.com/nschloe/kgt";
+    # Unspecified license therefore unfree
+    license = licenses.unfree;
+    maintainers = with maintainers; [ onny ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 608acae9ce55..f9b6962fbf8a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4868,6 +4868,8 @@ in {
     inherit (pkgs) keyutils;
   };
 
+  kgt = callPackage ../development/python-modules/kgt { };
+
   kicad = toPythonModule (pkgs.kicad.override {
     python3 = python;
   }).src;
