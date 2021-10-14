From: "Stig Palmquist" <stig@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sscep: init at 0.10.0
Date: Thu, 14 Oct 2021 12:59:24 +0000
Message-ID: <141630.patch.7306c75b5112@nixpkgs.nixlore.dev>
In-Reply-To: <141630@nixpkgs.nixlore.dev>
References: <141630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141630/commits/7306c75b511288d31c0e9ae5ac550e5814073f88
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/sscep/default.nix | 42 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/tools/security/sscep/default.nix

diff --git a/pkgs/tools/security/sscep/default.nix b/pkgs/tools/security/sscep/default.nix
new file mode 100644
index 000000000000..43aaf9a65429
--- /dev/null
+++ b/pkgs/tools/security/sscep/default.nix
@@ -0,0 +1,42 @@
+{ lib, stdenv
+, fetchFromGitHub
+, autoconf
+, automake
+, libtool
+, pkg-config
+, m4
+, openssl
+}:
+
+stdenv.mkDerivation rec {
+  pname = "sscep";
+  version = "0.10.0";
+
+  src = fetchFromGitHub {
+    owner = "certnanny";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "0q25z4s5sq97yrpv54wsrxr3vz9cd31ci04ffj6znb42scw50p62";
+  };
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+    libtool
+    pkg-config
+    m4
+  ];
+
+  buildInputs = [
+    openssl
+  ];
+
+  preConfigure = "./bootstrap.sh";
+
+  meta = with lib; {
+    description = "Command line client for the SCEP protocol";
+    homepage = "https://github.com/certnanny/sscep";
+    license = [ licenses.bsd3 licenses.openssl licenses.vsl10 ];
+    maintainers = [ maintainers.sgo ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cfe2b9f38915..76907025f61e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3434,6 +3434,8 @@ with pkgs;
 
   spacevim = callPackage ../applications/editors/spacevim { };
 
+  sscep = callPackage ../tools/security/sscep { };
+
   ssmsh = callPackage ../tools/admin/ssmsh { };
 
   stagit = callPackage ../development/tools/stagit { };
