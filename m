From: "Matthew Robbetts" <mrobbetts@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ravenna-lkm: init at 1.14
Date: Sun, 30 Jul 2023 23:33:46 +0000
Message-ID: <246268.patch.585c458d809d@nixpkgs.nixlore.dev>
In-Reply-To: <246268@nixpkgs.nixlore.dev>
References: <246268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246268/commits/585c458d809d9849afe35b9116a36f1f0eff6ef4
X-GitHub-Login: mrobbetts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++
 .../ravenna-alsa-lkm-bondagit/default.nix     | 40 +++++++++++++++++++
 pkgs/top-level/linux-kernels.nix              |  2 +
 3 files changed, 48 insertions(+)
 create mode 100644 pkgs/os-specific/linux/ravenna-alsa-lkm-bondagit/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b3e0562793d7..dae9c14bad0b 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18091,6 +18091,12 @@
     githubId = 15896005;
     name = "Vladyslav Burzakovskyy";
   };
+  mrobbetts = {
+    email = "mrobbetts@gmail.com";
+    github = "mrobbetts";
+    githubId = 1067896;
+    name = "Matthew Robbetts";
+  };
   MrSom3body = {
     email = "nix@sndh.dev";
     matrix = "@mrsom3body:matrix.org";
diff --git a/pkgs/os-specific/linux/ravenna-alsa-lkm-bondagit/default.nix b/pkgs/os-specific/linux/ravenna-alsa-lkm-bondagit/default.nix
new file mode 100644
index 000000000000..6bdc974c6cdb
--- /dev/null
+++ b/pkgs/os-specific/linux/ravenna-alsa-lkm-bondagit/default.nix
@@ -0,0 +1,40 @@
+{ lib, stdenv, fetchFromGitHub, kernel }:
+
+stdenv.mkDerivation rec {
+  name = "ravenna-alsa-lkm_${version}_${kernel.version}";
+
+  version = "1.14";
+
+  src = fetchFromGitHub {
+    owner = "bondagit";
+    repo = "ravenna-alsa-lkm";
+    rev = "7e3b67f35f7733fc7abc0bba53450ef9ca66785e";
+    sha256 = "sha256-iYZLnBsNLMwNlPk9lC0UUHoGyaPwqfN8z6nAGTMfpYA=";
+  };
+
+  hardeningDisable = [ "pic" ];
+
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+
+  enableParallelBuilding = true;
+
+  configurePhase = ''
+    cd driver
+    substituteInPlace ./Makefile --replace "/lib/modules" "${kernel.dev}/lib/modules"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install --verbose --mode=644 -D --target-directory="$out/lib/modules/${kernel.modDirVersion}/kernel/sound/drivers/ravenna" MergingRavennaALSA.ko
+    runHook postInstall
+  '';
+
+  meta = {
+    description =
+      "Merging Technologies' ALSA driver implementation of Ravenna and AES67, with additional work by bondagit";
+    homepage = "https://github.com/bondagit/ravenna-alsa-lkm";
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.mrobbetts ];
+  };
+}
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 26ef441980e6..14f5a7ca89ed 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -513,6 +513,8 @@ in
 
         r8168 = callPackage ../os-specific/linux/r8168 { };
 
+        ravenna-alsa-lkm-bondagit = callPackage ../os-specific/linux/ravenna-alsa-lkm-bondagit { };
+
         rtl8188eus-aircrack = callPackage ../os-specific/linux/rtl8188eus-aircrack { };
 
         rtl8192eu = callPackage ../os-specific/linux/rtl8192eu { };
