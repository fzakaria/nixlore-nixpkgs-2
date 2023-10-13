From: "Simon Garrelou" <simon@sixfoisneuf.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] passwdqc: init at 2.0.3
Date: Fri, 13 Oct 2023 15:09:39 +0000
Message-ID: <260903.patch.7d002329524f@nixpkgs.nixlore.dev>
In-Reply-To: <260903@nixpkgs.nixlore.dev>
References: <260903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260903/commits/7d002329524f3cf2e26da8c0edb570ac0e6cb0f7
X-GitHub-Login: simsor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/passwdqc/package.nix | 39 ++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/pa/passwdqc/package.nix

diff --git a/pkgs/by-name/pa/passwdqc/package.nix b/pkgs/by-name/pa/passwdqc/package.nix
new file mode 100644
index 000000000000..cfe6029ea068
--- /dev/null
+++ b/pkgs/by-name/pa/passwdqc/package.nix
@@ -0,0 +1,39 @@
+{ lib
+, fetchzip
+, libxcrypt
+, linux-pam
+, stdenv
+}:
+stdenv.mkDerivation rec {
+  pname = "passwdqc";
+  version = "2.0.3";
+
+  src = fetchzip {
+    url = "https://www.openwall.com/passwdqc/passwdqc-${version}.tar.gz";
+    hash = "sha256-EgPeccqS+DDDMBVMc4bd70EMnXFuyglftxuqoaYHwNY=";
+  };
+
+  buildInputs = [
+    linux-pam
+    libxcrypt
+  ];
+
+  makeFlags = [
+    "BINDIR=${placeholder "out"}/bin"
+    "DEVEL_LIBDIR=${placeholder "out"}/lib"
+    "SHARED_LIBDIR=${placeholder "out"}/lib"
+    "SECUREDIR=${placeholder "out"}/lib/secure"
+    "INCLUDEDIR=${placeholder "out"}/include"
+    "MANDIR=${placeholder "out"}/share/man"
+    "LOCALEDIR=${placeholder "out"}/share/locale"
+    "CONFDIR=${placeholder "out"}/etc"
+  ];
+
+  meta = with lib; {
+    description = "Password/passphrase strength checking and enforcement";
+    homepage = "https://www.openwall.com/passwdqc/";
+    platforms = platforms.linux;
+    license = licenses.bsd0;
+    maintainers = [ maintainers.simsor ];
+  };
+}
