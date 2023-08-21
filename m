From: =?utf-8?q?Alo=C3=AFs_Cochard?= <alois.cochard@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zita-lrx: init at 0.1.2
Date: Mon, 21 Aug 2023 07:51:48 +0000
Message-ID: <250510.patch.309ccc23abe1@nixpkgs.nixlore.dev>
In-Reply-To: <250510@nixpkgs.nixlore.dev>
References: <250510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250510/commits/309ccc23abe1280023759521723fc593c18ad0ad
X-GitHub-Login: aloiscochard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/zita-lrx/default.nix | 35 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/applications/audio/zita-lrx/default.nix

diff --git a/pkgs/applications/audio/zita-lrx/default.nix b/pkgs/applications/audio/zita-lrx/default.nix
new file mode 100644
index 000000000000..1638d7b8ee7a
--- /dev/null
+++ b/pkgs/applications/audio/zita-lrx/default.nix
@@ -0,0 +1,35 @@
+{ lib, stdenv, fetchurl, xorg, fftwSinglePrec, zita-resampler, libclxclient, libclthreads, cairo, libjack2, pkgconf }:
+
+stdenv.mkDerivation rec {
+  pname = "zita-lrx";
+  version = "0.1.2";
+
+  src = fetchurl {
+    url = "https://kokkinizita.linuxaudio.org/linuxaudio/downloads/${pname}-${version}.tar.bz2";
+    sha256 = "54740dc563ffb3f0a26aabd20dc6905f42a4e77dfb80ae71c3a2899eb8418c97";
+  };
+
+  buildInputs = with xorg; [
+    fftwSinglePrec zita-resampler libclxclient libX11 libXft libclthreads cairo libjack2
+    pkgconf
+  ];
+
+  preConfigure = ''
+    cd ./source/
+  '';
+
+  makeFlags = [
+    "PREFIX=$(out)"
+  ];
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    description = "A command line application providing crossover filters for Jack";
+    homepage = "https://kokkinizita.linuxaudio.org/linuxaudio/index.html";
+    license = licenses.gpl3Plus;
+    maintainers = with maintainers; [ aloiscochard ];
+    platforms = platforms.linux;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f78fa15ee7b4..1ac5151da394 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36947,6 +36947,8 @@ with pkgs;
 
   zita-at1 = callPackage ../applications/audio/zita-at1 { };
 
+  zita-lrx = callPackage ../applications/audio/zita-lrx { };
+
   zita-njbridge = callPackage ../applications/audio/zita-njbridge { };
 
   zola = callPackage ../applications/misc/zola {
