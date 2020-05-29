From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] swtpm: init at 0.3.1
Date: Fri, 29 May 2020 04:08:47 +0000
Message-ID: <89143.patch.3ceb5efad98d@nixpkgs.nixlore.dev>
In-Reply-To: <89143@nixpkgs.nixlore.dev>
References: <89143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89143/commits/3ceb5efad98da65539c4a18b40c24e500b95a0bd
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/swtpm/default.nix          | 69 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 71 insertions(+)
 create mode 100644 pkgs/applications/virtualization/swtpm/default.nix

diff --git a/pkgs/applications/virtualization/swtpm/default.nix b/pkgs/applications/virtualization/swtpm/default.nix
new file mode 100644
index 000000000000..293aaf87c6e4
--- /dev/null
+++ b/pkgs/applications/virtualization/swtpm/default.nix
@@ -0,0 +1,69 @@
+{ stdenv
+, fetchFromGitHub
+, expect
+, fuse
+, nettools
+, python3Packages
+, trousers
+, tpm-tools
+, gnutls
+, openssl
+, glib
+, socat
+, pkgconfig
+, autoconf
+, automake
+, autoreconfHook
+, libtool
+, libtpms
+, libtasn1
+, libseccomp
+, file
+}:
+
+stdenv.mkDerivation rec {
+  pname = "swtpm";
+  version = "0.3.1";
+
+  src = fetchFromGitHub {
+    owner = "stefanberger";
+    repo = "swtpm";
+    rev = "v${version}";
+    sha256 = "06frkaxdsnxy4a71ym9wd933fl7mvvnmxcm2jbqb8k5niz135p1x";
+  };
+
+  buildInputs = [
+    expect
+    fuse
+    nettools
+    python3Packages.python
+    python3Packages.twisted
+    trousers
+    tpm-tools
+    gnutls
+    openssl
+    glib
+    socat
+  ];
+  nativeBuildInputs = [
+    pkgconfig
+    autoconf
+    automake
+    autoreconfHook
+
+    libtool
+    libtpms
+    libtasn1
+    libseccomp
+
+    file
+  ];
+
+  meta = with stdenv.lib; {
+    description = "Libtpms-based TPM emulator with socket, character device, and Linux CUSE interface.";
+    homepage = "https://github.com/stefanberger/swtpm";
+    license = licenses.bsd3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 27c138951b23..6d053c196906 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15198,6 +15198,8 @@ in
 
   swiftclient = python3.pkgs.callPackage ../tools/admin/swiftclient { };
 
+  swtpm = callPackage ../applications/virtualization/swtpm { };
+
   sword = callPackage ../development/libraries/sword { };
 
   biblesync = callPackage ../development/libraries/biblesync { };
