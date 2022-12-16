From: "Zhaofeng Li" <hello@zhaofeng.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cemu: Add updateScript
Date: Fri, 16 Dec 2022 08:31:27 +0000
Message-ID: <206359.patch.3d260d18b61b@nixpkgs.nixlore.dev>
In-Reply-To: <206359@nixpkgs.nixlore.dev>
References: <206359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206359/commits/3d260d18b61bab7b7c38a51d8bb2d01ffd386403
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise r-ryantm attempts to check updates for the CEmu
calculator emulator instead.
---
 pkgs/applications/emulators/cemu/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/emulators/cemu/default.nix b/pkgs/applications/emulators/cemu/default.nix
index 5df0aa7762ec..e5c305ef39bf 100644
--- a/pkgs/applications/emulators/cemu/default.nix
+++ b/pkgs/applications/emulators/cemu/default.nix
@@ -25,6 +25,8 @@
 , zarchive
 
 , vulkan-loader
+
+, nix-update-script
 }:
 
 stdenv.mkDerivation rec {
@@ -113,6 +115,10 @@ stdenv.mkDerivation rec {
     )
   '';
 
+  passthru.updateScript = nix-update-script {
+    attrPath = pname;
+  };
+
   meta = with lib; {
     description = "Cemu is a Wii U emulator";
     homepage = "https://cemu.info";
