From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libtpms: init at 0.7.1
Date: Fri, 29 May 2020 04:08:46 +0000
Message-ID: <89143.patch.589d8bfee68c@nixpkgs.nixlore.dev>
In-Reply-To: <89143@nixpkgs.nixlore.dev>
References: <89143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89143/commits/589d8bfee68c64f6f2bdfe2b4ab5f56c72ba0489
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/libtpms/default.nix | 45 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/libraries/libtpms/default.nix

diff --git a/pkgs/development/libraries/libtpms/default.nix b/pkgs/development/libraries/libtpms/default.nix
new file mode 100644
index 000000000000..6ff11fffe65e
--- /dev/null
+++ b/pkgs/development/libraries/libtpms/default.nix
@@ -0,0 +1,45 @@
+{ stdenv
+, fetchFromGitHub
+, openssl
+, libtool
+, perl
+, autoconf
+, automake
+, autoreconfHook
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libtpms";
+  version = "0.7.1";
+
+  src = fetchFromGitHub {
+    owner = "stefanberger";
+    repo = "libtpms";
+    rev = "v${version}";
+    sha256 = "182i75igc6khwkidaqy8rbvxdz30z1p9g126mi3a0mvnwhg6g8rq";
+  };
+
+  configureFlags = [
+    "--with-tpm2"
+    "--with-openssl"
+  ];
+
+  buildInputs = [
+    openssl
+    libtool
+  ];
+  nativeBuildInputs = [
+    perl
+    autoconf
+    automake
+    autoreconfHook
+  ];
+
+  meta = with stdenv.lib; {
+    description = "The libtpms library provides software emulation of a Trusted Platform Module (TPM 1.2 and TPM 2.0)";
+    homepage = "https://github.com/stefanberger/libtpms";
+    license = licenses.bsd3;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 933a7544fb77..27c138951b23 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13813,6 +13813,8 @@ in
 
   libtgvoip = callPackage ../development/libraries/libtgvoip { };
 
+  libtpms = callPackage ../development/libraries/libtpms { };
+
   libtsm = callPackage ../development/libraries/libtsm { };
 
   libgeotiff = callPackage ../development/libraries/libgeotiff { };
