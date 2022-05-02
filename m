From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/20] raspberrypifw-master: init as copy of rpifw (2022-11-15: 494eb71)
Date: Mon, 02 May 2022 19:56:42 +0000
Message-ID: <171308.patch.39bc0beac282@nixpkgs.nixlore.dev>
In-Reply-To: <171308@nixpkgs.nixlore.dev>
References: <171308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171308/commits/39bc0beac2821d02a08a6d727ed94c1bb0541e97
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/firmware/raspberrypi/master.nix     | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/os-specific/linux/firmware/raspberrypi/master.nix

diff --git a/pkgs/os-specific/linux/firmware/raspberrypi/master.nix b/pkgs/os-specific/linux/firmware/raspberrypi/master.nix
new file mode 100644
index 000000000000..fd0cf469e568
--- /dev/null
+++ b/pkgs/os-specific/linux/firmware/raspberrypi/master.nix
@@ -0,0 +1,37 @@
+{ lib, stdenvNoCC, fetchFromGitHub }:
+
+let verinfo = {
+  version = "2022-11-15";
+  rev = "494eb71e5adfca31ec65dd535fce73de3c7c2efa";
+  hash = "sha256-ybJmHFAPMuqLs4gbr2VuJA1ET5eaSVfU9/Gfib7n/PM=";
+}; in
+stdenvNoCC.mkDerivation rec {
+  # NOTE: this should be updated with linux_rpi
+  pname = "raspberrypi-firmware-master";
+  # not a versioned tag, but this is "stable" as of 2022-01-10
+  version = verinfo.version;
+
+  src = fetchFromGitHub {
+    owner = "raspberrypi";
+    repo = "firmware";
+    inherit (verinfo) rev hash;
+  };
+
+  installPhase = ''
+    mkdir -p $out/share/raspberrypi/
+    mv boot "$out/share/raspberrypi/"
+  '';
+
+  dontConfigure = true;
+  dontBuild = true;
+  dontFixup = true;
+
+  meta = with lib; {
+    description = "Firmware for the Raspberry Pi board (unstable master branch)";
+    homepage = "https://github.com/raspberrypi/firmware";
+    license = licenses.unfreeRedistributableFirmware; # See https://github.com/raspberrypi/firmware/blob/master/boot/LICENCE.broadcom
+    maintainers = with maintainers; [ dezgeg ];
+    broken = stdenvNoCC.isDarwin; # Hash mismatch on source, mystery.
+    inherit verinfo;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 61d84a347e49..bf76e7854e9b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26173,6 +26173,7 @@ with pkgs;
   rasdaemon = callPackage ../os-specific/linux/rasdaemon { };
 
   raspberrypifw = callPackage ../os-specific/linux/firmware/raspberrypi {};
+  raspberrypifw-master = callPackage ../os-specific/linux/firmware/raspberrypi/master.nix {};
   raspberrypiWirelessFirmware = callPackage ../os-specific/linux/firmware/raspberrypi-wireless { };
 
   raspberrypi-eeprom = callPackage ../os-specific/linux/raspberrypi-eeprom {};
