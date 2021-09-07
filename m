From: "Yurii Matsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluez: add experimental support
Date: Tue, 07 Sep 2021 11:43:51 +0000
Message-ID: <136980.patch.515fc8eeacda@nixpkgs.nixlore.dev>
In-Reply-To: <136980@nixpkgs.nixlore.dev>
References: <136980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136980/commits/515fc8eeacda0154e6b744c7a4b4d4709c1bc2c1
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/bluez/default.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/bluez/default.nix b/pkgs/os-specific/linux/bluez/default.nix
index 3d345e68f3c3..fcd0ca563fa6 100644
--- a/pkgs/os-specific/linux/bluez/default.nix
+++ b/pkgs/os-specific/linux/bluez/default.nix
@@ -13,13 +13,16 @@
 , readline
 , systemd
 , udev
-}: let
+, enableExperimental ? false
+}:
+let
   pythonPath = with python3.pkgs; [
     dbus-python
     pygobject3
     recursivePthLoader
   ];
-in stdenv.mkDerivation rec {
+in
+stdenv.mkDerivation rec {
   pname = "bluez";
   version = "5.61";
 
@@ -84,7 +87,14 @@ in stdenv.mkDerivation rec {
     # To provide ciptool, sdptool, and rfcomm (unmaintained)
     # superseded by new D-Bus APIs
     "--enable-deprecated"
-  ];
+  ]
+  # Enables build of experimental tools. Details:
+  # https://github.com/bluez/bluez/blob/8c0c82c9e966654002350ada8489ca577896566a/README#L229
+  # Do not confuse with -E/--experimental argument for bluetoothd used to enable
+  # experimental D-Bus Interfaces. For the latter you might want to consider
+  # flipping the swhitch here:
+  # https://github.com/bluez/bluez/blob/8c0c82c9e966654002350ada8489ca577896566a/src/main.conf#L99
+  ++ lib.optional enableExperimental "--enable-experimental";
 
   # Work around `make install' trying to create /var/lib/bluetooth.
   installFlags = [ "statedir=$(TMPDIR)/var/lib/bluetooth" ];
