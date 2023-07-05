From: "exploitoverload" <me@exploitoverload.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bloodhound-python: init at 1.0.1
Date: Wed, 05 Jul 2023 17:48:53 +0000
Message-ID: <241726.patch.af50c21d65ab@nixpkgs.nixlore.dev>
In-Reply-To: <241726@nixpkgs.nixlore.dev>
References: <241726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241726/commits/af50c21d65abf561338741b4a278d16ebb4a7754
X-GitHub-Login: exploitoverload
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 ++++
 .../security/bloodhound-python/default.nix    | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 37 insertions(+)
 create mode 100644 pkgs/tools/security/bloodhound-python/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8efdbc44f19d..4fa2a84a18d2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5147,6 +5147,12 @@
       fingerprint = "FC1D 3E4F CBCA 80DF E870  6397 C811 6E3A 0C1C A76A";
     }];
   };
+  exploitoverload = {
+    email = "nix@exploitoverload.com";
+    github = "exploitoverload";
+    githubId = 99678549;
+    name = "Asier Armenteros";
+  };
   extends = {
     email = "sharosari@gmail.com";
     github = "ImExtends";
diff --git a/pkgs/tools/security/bloodhound-python/default.nix b/pkgs/tools/security/bloodhound-python/default.nix
new file mode 100644
index 000000000000..ba06679b5f00
--- /dev/null
+++ b/pkgs/tools/security/bloodhound-python/default.nix
@@ -0,0 +1,29 @@
+{ lib, fetchFromGitHub, python3 }:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "bloodhound-python";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "fox-it";
+    repo = "BloodHound.py";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-K74VntcRcIgKu48JhLuWeFcqPQg7vurd0+H1e6Kk3Rg=";
+  };
+
+  propagatedBuildInputs = with python3.pkgs; [
+    impacket
+    ldap3
+    dnspython
+  ];
+
+  doCheck = false;
+
+  meta = with lib; {
+      description = "Python based ingestor for BloodHound, based on Impacket.";
+      homepage = "https://github.com/fox-it/BloodHound.py";
+      platforms = [ "x86_64-linux" ]; 
+      license = licenses.mit;
+      maintainers = with maintainers; [ exploitoverload ];
+    };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e60adcfe1bc4..cdf7ac2117b6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -348,6 +348,8 @@ with pkgs;
 
   blst = callPackage ../development/libraries/blst { };
 
+  bloodhound-python = callPackage ../tools/security/bloodhound-python { };
+
   bodyclose = callPackage ../development/tools/bodyclose { };
 
   bootstrap-studio = callPackage ../development/web/bootstrap-studio { };
