From: "Twingate Build Bot" <build-bot@twingate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] twingate: 1.0.83 -> 2023.227.93198
Date: Tue, 15 Aug 2023 12:12:24 +0000
Message-ID: <249324.patch.13c000ea31fe@nixpkgs.nixlore.dev>
In-Reply-To: <249324@nixpkgs.nixlore.dev>
References: <249324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249324/commits/13c000ea31fe25913e7060e17116a60e2b2c09b6
X-GitHub-Login: twingate-build-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/twingate.nix  |  2 +-
 .../networking/twingate/default.nix           | 20 ++++++-------------
 2 files changed, 7 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/services/networking/twingate.nix b/nixos/modules/services/networking/twingate.nix
index 170d392bf213..1454a7431cd2 100644
--- a/nixos/modules/services/networking/twingate.nix
+++ b/nixos/modules/services/networking/twingate.nix
@@ -12,7 +12,7 @@ in
   config = lib.mkIf cfg.enable {
     systemd.packages = [ cfg.package ];
     systemd.services.twingate = {
-      preStart = "cp -r --update=none ${cfg.package}/etc/twingate/. /etc/twingate/";
+      preStart = "cp -r -n ${cfg.package}/etc/twingate/. /etc/twingate/";
       wantedBy = [ "multi-user.target" ];
     };
 
diff --git a/pkgs/applications/networking/twingate/default.nix b/pkgs/applications/networking/twingate/default.nix
index cd72539f77cd..4e84c9626919 100644
--- a/pkgs/applications/networking/twingate/default.nix
+++ b/pkgs/applications/networking/twingate/default.nix
@@ -13,25 +13,17 @@
 
 stdenv.mkDerivation rec {
   pname = "twingate";
-  version = "1.0.83+88994";
+  version = "2023.227.93197";
 
   src = fetchurl {
     url = "https://binaries.twingate.com/client/linux/DEB/x86_64/${version}/twingate-amd64.deb";
-    hash = "sha256-rPYjGSrjSNSdjMZRP0Gd7a9lRC+I06oOvZZEUEJ6s5k=";
+    hash = "sha256-YV56U+RXpTOJvyufVKtTY1c460//ZJcifq2XroTQLXU=";
   };
 
-  buildInputs = [
-    dbus
-    curl
-    libnl
-    udev
-    cryptsetup
-  ];
-
-  nativeBuildInputs = [
-    dpkg
-    autoPatchelfHook
-  ];
+  buildInputs = [ dbus curl libnl udev cryptsetup ];
+  nativeBuildInputs = [ dpkg autoPatchelfHook ];
+
+  unpackCmd = "mkdir root ; dpkg-deb -x $curSrc root";
 
   postPatch = ''
     while read file; do
