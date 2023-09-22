From: "Takafumi Asano" <cariandrum22@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] intel-ipsec-mb: init at 1.3
Date: Fri, 22 Sep 2023 01:45:01 +0000
Message-ID: <256601.patch.f2d97c97253a@nixpkgs.nixlore.dev>
In-Reply-To: <256601@nixpkgs.nixlore.dev>
References: <256601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256601/commits/f2d97c97253abb33d20489752cab47a601840f8d
X-GitHub-Login: cariandrum22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/intel-ipsec-mb/default.nix      | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/libraries/intel-ipsec-mb/default.nix

diff --git a/pkgs/development/libraries/intel-ipsec-mb/default.nix b/pkgs/development/libraries/intel-ipsec-mb/default.nix
new file mode 100644
index 000000000000..f8d13064fbc1
--- /dev/null
+++ b/pkgs/development/libraries/intel-ipsec-mb/default.nix
@@ -0,0 +1,37 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, nasm
+}:
+
+stdenv.mkDerivation rec {
+  pname = "intel-ipsec-mb";
+  version = "1.3";
+
+  src = fetchFromGitHub {
+    owner = "intel";
+    repo = "intel-ipsec-mb";
+    rev = "v${version}";
+    sha256 = "sha256-H6QkThIHRbRZMICKYFGF1zE2zSvGX+WMPr84rpnMHw8=";
+  };
+  sourceRoot = "source/lib";
+
+  nativeBuildInputs = [ nasm ];
+
+  makeFlags = [ "PREFIX=$(out)" "NOLDCONFIG=y"];
+
+  doCheck = true;
+
+  meta = with lib; {
+    homepage = "https://github.com/intel/intel-ipsec-mb";
+    license = licenses.bsd3;
+    description = "Intel Multi-Buffer Crypto for IPsec Library";
+    longDescription = ''
+      The library provides software crypto acceleration primarily targeting packet processing
+      applications. It can be used for application such as: IPsec, TLS, Wireless (RAN), Cable or
+      MPEG DRM.
+    '';
+    platforms = [ "x86_64-linux" "x86_64-freebsd" ];
+    maintainers = with maintainers; [ cariandrum22 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9cf0a108884c..3152ba9af698 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22367,6 +22367,8 @@ with pkgs;
 
   intel-gmmlib = callPackage ../development/libraries/intel-gmmlib { };
 
+  intel-ipsec-mb = callPackage ../development/libraries/intel-ipsec-mb { };
+
   intel-media-driver = callPackage ../development/libraries/intel-media-driver { };
 
   intltool = callPackage ../development/tools/misc/intltool { };
