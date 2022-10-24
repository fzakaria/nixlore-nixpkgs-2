From: "Luca Fulchir" <luker@fenrirproject.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gasket: init at 1.0-18
Date: Mon, 24 Oct 2022 19:58:53 +0000
Message-ID: <197610.patch.0346cb5ed4ab@nixpkgs.nixlore.dev>
In-Reply-To: <197610@nixpkgs.nixlore.dev>
References: <197610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197610/commits/0346cb5ed4abde3861737b804bd26275da32d63c
X-GitHub-Login: LucaFulchir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gasket/apex kernel drivers were removed from staging in 5.13
but hardware is still being sold that needs this drivers

Signed-off-by: Luca Fulchir <luker@fenrirproject.org>
---
 pkgs/os-specific/linux/gasket/default.nix | 48 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 +
 pkgs/top-level/linux-kernels.nix          |  2 +
 3 files changed, 52 insertions(+)
 create mode 100644 pkgs/os-specific/linux/gasket/default.nix

diff --git a/pkgs/os-specific/linux/gasket/default.nix b/pkgs/os-specific/linux/gasket/default.nix
new file mode 100644
index 000000000000..e2cb6c79095d
--- /dev/null
+++ b/pkgs/os-specific/linux/gasket/default.nix
@@ -0,0 +1,48 @@
+{ lib, stdenv, fetchurl, dpkg, kernel }:
+
+stdenv.mkDerivation rec {
+  pname = "gasket";
+  version = "1.0";
+  revision = "18";
+  name = "gasket-${version}";
+
+  src = fetchurl {
+    url = "https://packages.cloud.google.com/apt/pool/gasket-dkms_1.0-18_all_00606bc20aed9a7d2a9da7a6d51a87dbc7f275be392fb3e1131ef6f627a49168.deb";
+    name = "gasket-dkms_${version}-${revision}.deb";
+    sha256 = "0s4ilhkzdxhy2ghv6brrprsz5iyvhwddb9m7klm7v6pd1b16nq00";
+  };
+
+  hardeningDisable = [ "pic" ];
+
+  KSRC = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
+
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+
+  buildInputs = [ dpkg ];
+
+  unpackPhase = ''
+    dpkg-deb -x "$src" .
+    cd usr/src/gasket-1.0
+  '';
+
+  patchPhase = ''
+    sed -i "s|/lib/modules/\$(KVERSION)/build|${KSRC}|g" Makefile
+  '';
+
+  installPhase = ''
+    mkdir -p $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/staging/gasket
+    install -Dm644 apex.ko -t $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/staging/gasket
+    install -Dm644 gasket.ko -t $out/lib/modules/${kernel.modDirVersion}/kernel/drivers/staging/gasket
+  '';
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    description = "Gasket provides support for Google ASICs, e.g: the Coral EdgeTPU.";
+    homepage = "https://coral.withgoogle.com/";
+    license = licenses.gpl2Only;
+    maintainers = [ maintainers.luker ];
+    platforms = platforms.linux;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4558f3d741f2..179cf7a88338 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26172,6 +26172,8 @@ with pkgs;
 
   fxload = callPackage ../os-specific/linux/fxload { };
 
+  gasket = callPackage ../os-specific/linux/gasket { };
+
   gfxtablet = callPackage ../os-specific/linux/gfxtablet { };
 
   gmailctl = callPackage ../applications/networking/gmailctl { };
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 8ab653c6533e..3270886bcb27 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -338,6 +338,8 @@ in {
 
     fwts-efi-runtime = callPackage ../os-specific/linux/fwts/module.nix { };
 
+    gasket = callPackage ../os-specific/linux/gasket { };
+
     gcadapter-oc-kmod = callPackage ../os-specific/linux/gcadapter-oc-kmod { };
     hid-nintendo = callPackage ../os-specific/linux/hid-nintendo { };
 
