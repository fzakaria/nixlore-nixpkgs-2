From: "Twingate Build Bot" <build-bot@twingate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] twingate client: 1.0.60 -> 1.0.82
Date: Wed, 14 Jun 2023 23:27:57 +0000
Message-ID: <237847.patch.932b4f077286@nixpkgs.nixlore.dev>
In-Reply-To: <237847@nixpkgs.nixlore.dev>
References: <237847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237847/commits/932b4f07728659591ee3a41ebc13c96ae158512d
X-GitHub-Login: twingate-build-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/twingate.nix    | 2 +-
 pkgs/applications/networking/twingate/default.nix | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/twingate.nix b/nixos/modules/services/networking/twingate.nix
index 17140bffd218..ab6dca2bf1a0 100644
--- a/nixos/modules/services/networking/twingate.nix
+++ b/nixos/modules/services/networking/twingate.nix
@@ -14,7 +14,7 @@ in {
   config = mkIf cfg.enable {
 
     networking.firewall.checkReversePath = lib.mkDefault false;
-    networking.networkmanager.enable = true;
+    services.resolved.enable = true;
 
     environment.systemPackages = [ pkgs.twingate ]; # for the CLI
     systemd.packages = [ pkgs.twingate ];
diff --git a/pkgs/applications/networking/twingate/default.nix b/pkgs/applications/networking/twingate/default.nix
index 33e0820bec9f..2515447bd738 100644
--- a/pkgs/applications/networking/twingate/default.nix
+++ b/pkgs/applications/networking/twingate/default.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation rec {
   pname = "twingate";
-  version = "1.0.60";
+  version = "1.0.82+83881";
 
   src = fetchurl {
-    url = "https://binaries.twingate.com/client/linux/DEB/${version}/twingate-amd64.deb";
-    sha256 = "b308c422af8a33ecd58e21a10a72c353351a189df67006e38d1ec029a93d5678";
+    url = "https://binaries.twingate.com/client/linux/DEB/x86_64/${version}/twingate-amd64.deb";
+    sha256 = "0b2cf2b2d27a30932a4d90c95ff12e30a5a9bd5d94e97d094509858569f1300b";
   };
 
   buildInputs = [ dbus curl libnl udev cryptsetup ];
