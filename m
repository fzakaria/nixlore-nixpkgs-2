From: "Arcade Wise" <l3gacy.b3ta@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/19] Create the gay package!
Date: Mon, 16 Aug 2021 23:41:46 +0000
Message-ID: <134375.patch.cfa411e491e7@nixpkgs.nixlore.dev>
In-Reply-To: <134375@nixpkgs.nixlore.dev>
References: <134375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134375/commits/cfa411e491e7b7d0676d9b5c4c739eb573674f81
X-GitHub-Login: l3gacyb3ta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix |  6 ++++++
 pkgs/tools/misc/gay/default.nix | 24 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  4 ++++
 3 files changed, 34 insertions(+)
 create mode 100644 pkgs/tools/misc/gay/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9bf862302d6b..0a95064a8c75 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5917,6 +5917,12 @@
     githubId = 72546287;
     name = "L3af";
   };
+  l3gacyb3ta = {
+    email = "arcade@omg.lol";
+    github = "l3gacyb3ta";
+    githubId = 58434499;
+    name = "Arcade Wise";
+  };
   lach = {
     email = "iam@lach.pw";
     github = "CertainLach";
diff --git a/pkgs/tools/misc/gay/default.nix b/pkgs/tools/misc/gay/default.nix
new file mode 100644
index 000000000000..b5d7f85c2638
--- /dev/null
+++ b/pkgs/tools/misc/gay/default.nix
@@ -0,0 +1,24 @@
+{ lib, buildPythonPackage, fetchPypi }:
+
+buildPythonPackage rec {
+  pname = "gay";
+  version = "1.2.8";
+  
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "07ay0xjjjrm7qxz4c10s5mn2029rqq4m5ai26ypi5dh91al0g0pz";
+  };
+
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://github.com/ms-jpq/gay";
+    description = "Colour your text / terminal to be more gay.";
+    longDescription = ''
+      Colour your text / terminal to be more gay.
+      Gayer version of lolcat.
+    '';
+    license = licenses.publicDomain;
+    maintainers = with maintainers; [ l3gacyb3ta ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8d6d2b4248ee..89d7a82d7f7c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1546,6 +1546,10 @@ with pkgs;
 
   fxlinuxprintutil = callPackage ../tools/misc/fxlinuxprintutil { };
 
+  gay = callPackage ../tools/misc/gay {
+    inherit (python38Packages) buildPythonPackage fetchPypi;
+  };
+
   genann = callPackage ../development/libraries/genann { };
 
   genpass = callPackage ../tools/security/genpass {
