From: "Arthur Gautier" <baloo@superbaloo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtpms: init at 0.7.4
Date: Wed, 17 Feb 2021 04:04:11 +0000
Message-ID: <113361.patch.97d29044a88e@nixpkgs.nixlore.dev>
In-Reply-To: <113361@nixpkgs.nixlore.dev>
References: <113361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113361/commits/97d29044a88eedd8e6b342b60d73e44836bdf36d
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Arthur Gautier <baloo@superbaloo.net>
---
 pkgs/tools/security/libtpms/default.nix | 57 +++++++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/tools/security/libtpms/default.nix

diff --git a/pkgs/tools/security/libtpms/default.nix b/pkgs/tools/security/libtpms/default.nix
new file mode 100644
index 000000000000..f2e87b8dc01e
--- /dev/null
+++ b/pkgs/tools/security/libtpms/default.nix
@@ -0,0 +1,57 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, pkgconfig
+, autoconf, automake, libtool
+, openssl, perl
+, tpm2Support ? false
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libtpms";
+  version = "0.7.4";
+
+  src = fetchFromGitHub {
+    owner = "stefanberger";
+    repo = "libtpms";
+    rev = "v${version}";
+    sha256 = "sha256-nZSBD3WshlZHVMBFmDBBdFkhBjNgtASfg6+lYOOAhZ8=";
+  };
+
+  nativeBuildInputs = [
+    autoconf automake libtool
+    pkgconfig
+    perl # needed for pod2man
+  ];
+  buildInputs = [
+    openssl
+  ];
+
+  outputs = [
+    "out"
+    "lib"
+    "man"
+    "dev"
+  ];
+  patchPhase = ''
+    patchShebangs bootstrap.sh
+  '';
+  preConfigure = ''
+    ./bootstrap.sh
+  '';
+
+  enableParallelBuilding = true;
+
+  configureFlags = [
+    "--with-openssl"
+  ] ++ lib.optionals tpm2Support [
+    "--with-tpm2" # TPM2 support is flagged experimental by upstream
+  ];
+
+  meta = {
+    description = "The libtpms library provides software emulation of a Trusted Platform Module (TPM 1.2 and TPM 2.0)";
+    homepage = https://github.com/stefanberger/libtpms;
+    license = stdenv.lib.licenses.bsd3;
+    maintainers = [ stdenv.lib.maintainers.baloo ];
+  };
+}
