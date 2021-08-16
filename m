From: "Arcade Wise" <l3gacy.b3ta@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/19] gay: init on 1.2.8
Date: Mon, 16 Aug 2021 23:42:03 +0000
Message-ID: <134375.patch.2fb830b80147@nixpkgs.nixlore.dev>
In-Reply-To: <134375@nixpkgs.nixlore.dev>
References: <134375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134375/commits/2fb830b801470e0ff10be82fa5d9443996a53372
X-GitHub-Login: l3gacyb3ta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/gay/default.nix | 24 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  4 ++++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/tools/misc/gay/default.nix

diff --git a/pkgs/tools/misc/gay/default.nix b/pkgs/tools/misc/gay/default.nix
new file mode 100644
index 000000000000..b3323cea2967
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
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8d6d2b4248ee..8023059c88a0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1548,6 +1548,10 @@ with pkgs;
 
   genann = callPackage ../development/libraries/genann { };
 
+  gay = callPackage ../tools/misc/gay {
+    inherit (python3Packages) buildPythonPackage fetchPypi;
+  };
+
   genpass = callPackage ../tools/security/genpass {
     inherit (darwin.apple_sdk.frameworks) CoreFoundation Security;
   };
