From: "Lyle Mantooth" <lyle.mantooth@primasupply.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qusb2snes: init at 0.7.19.1
Date: Sun, 13 Dec 2020 15:48:06 +0000
Message-ID: <106836.patch.49c216948cbf@nixpkgs.nixlore.dev>
In-Reply-To: <106836@nixpkgs.nixlore.dev>
References: <106836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106836/commits/49c216948cbf92d1c436f80697d5407154df5596
X-GitHub-Login: IslandUsurper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/qusb2snes/default.nix          | 29 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/applications/networking/qusb2snes/default.nix

diff --git a/pkgs/applications/networking/qusb2snes/default.nix b/pkgs/applications/networking/qusb2snes/default.nix
new file mode 100644
index 000000000000..e46c09db9676
--- /dev/null
+++ b/pkgs/applications/networking/qusb2snes/default.nix
@@ -0,0 +1,29 @@
+{ lib, fetchFromGitHub, mkDerivation, git, qmake, qtbase, qtserialport, qtwebsockets }:
+
+mkDerivation rec {
+  pname = "QUsb2snes";
+  version = "0.7.19.1";
+
+  src = fetchFromGitHub {
+    owner = "Skarsnik";
+    repo = "QUsb2snes";
+    rev = "v${version}";
+    sha256 = "1fj09sj072j3055dfjfbhzil0hqz2bv3mwv09477iz17bvifhf3k";
+  };
+
+  buildInputs = [ git qtbase qtserialport qtwebsockets ];
+  nativeBuildInputs = [ qmake ];
+
+  qmakeFlags = [ "${src}/QUsb2snes.pro" ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp ./QUsb2Snes $out/bin
+  '';
+
+  meta = with lib; {
+    description = "A Qt based webserver for usb2snes";
+    license = licenses.gpl3Only;
+    maintainers = [ maintainers.islandusurper ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6984ee0a757b..0372276678c5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6763,6 +6763,8 @@ in
 
   quota = if stdenv.isLinux then linuxquota else unixtools.quota;
 
+  qusb2snes = libsForQt5.callPackage ../applications/networking/qusb2snes { };
+
   qvge = libsForQt5.callPackage ../applications/graphics/qvge { };
 
   qview = libsForQt5.callPackage ../applications/graphics/qview {};
