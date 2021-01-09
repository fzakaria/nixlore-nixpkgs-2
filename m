From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tmp: fix reboots after 56d7e7492cbf2d61bd570f5b0a8015040e80aae9
Date: Sat, 09 Jan 2021 19:37:22 +0000
Message-ID: <108881.patch.95c9dce4d543@nixpkgs.nixlore.dev>
In-Reply-To: <108881@nixpkgs.nixlore.dev>
References: <108881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108881/commits/95c9dce4d54340b8ea1093794fdfdc2c50ddb210
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/tmp.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/system/boot/tmp.nix b/nixos/modules/system/boot/tmp.nix
index 837e308cbea9..c14423112803 100644
--- a/nixos/modules/system/boot/tmp.nix
+++ b/nixos/modules/system/boot/tmp.nix
@@ -30,6 +30,12 @@ with lib;
 
   config = {
 
+    systemd.additionalUpstreamSystemUnits = optional config.boot.tmpOnTmpfs "tmp.mount";
+
+    # we override the mount options, because systemd defaults to a size of 10% and an inode limit of 400k since 246
+    # the 10% size was reverted in 247, but the inode limit kept
+    # for large (e.g. chromium or libreoffice) or many concurrent builds in /tmp, running into this is quite easy
+    # the override works with regular systemd unit merging logic
     systemd.mounts = mkIf config.boot.tmpOnTmpfs [
       {
         what = "tmpfs";
