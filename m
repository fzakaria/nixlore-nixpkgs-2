From: "Marco A L Barbosa" <malbarbo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] init: nudatus at 0.0.5
Date: Thu, 09 Jun 2022 13:36:42 +0000
Message-ID: <177034.patch.8037ab16284d@nixpkgs.nixlore.dev>
In-Reply-To: <177034@nixpkgs.nixlore.dev>
References: <177034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177034/commits/8037ab16284d91fa77a07ae31ddd8c916bf05866
X-GitHub-Login: malbarbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nudatus/default.nix        | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/nudatus/default.nix

diff --git a/pkgs/development/python-modules/nudatus/default.nix b/pkgs/development/python-modules/nudatus/default.nix
new file mode 100644
index 000000000000..a06b41952587
--- /dev/null
+++ b/pkgs/development/python-modules/nudatus/default.nix
@@ -0,0 +1,29 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonPackages
+}:
+
+buildPythonPackage rec {
+  pname = "nudatus";
+  version = "0.0.5";
+
+  src = fetchFromGitHub {
+    owner = "ZanderBrown";
+    repo = pname;
+    rev = version;
+    sha256 = "yNFidirDkf624Zta8hcG/b/Q5RDzPtoCHEepSXdARXA=";
+  };
+
+  checkInputs = with pythonPackages; [ pytest ];
+  checkPhase = ''
+    py.test
+  '';
+
+  meta = with lib; {
+    description = "Strip comments from python scripts.";
+    homepage = "https://github.com/ZanderBrown/nudatus";
+    license = with licenses; [ mit ];
+    maintainers = with maintainers; [ malbarbo ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2e553cf8addf..c3e4656a43ec 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5921,6 +5921,8 @@ in {
 
   ntplib = callPackage ../development/python-modules/ntplib { };
 
+  nudatus = callPackage ../development/python-modules/nudatus { };
+
   Nuitka = callPackage ../development/python-modules/nuitka { };
 
   nulltype = callPackage ../development/python-modules/nulltype { };
