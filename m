From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Apply suggestions from code review
Date: Mon, 02 Aug 2021 14:12:11 +0000
Message-ID: <132420.patch.4743a88f12c6@nixpkgs.nixlore.dev>
In-Reply-To: <132420@nixpkgs.nixlore.dev>
References: <132420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132420/commits/4743a88f12c66f3f666035c5cc7e0c5cc19588a0
X-GitHub-Login: ngiger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/uhk-agent/default.nix      | 3 +++
 pkgs/os-specific/linux/uhk-udev-rules/default.nix | 2 +-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/uhk-agent/default.nix b/pkgs/os-specific/linux/uhk-agent/default.nix
index 823ec48f8523..87ec12d6945d 100644
--- a/pkgs/os-specific/linux/uhk-agent/default.nix
+++ b/pkgs/os-specific/linux/uhk-agent/default.nix
@@ -26,6 +26,9 @@ in appimageTools.wrapType2 {
       --replace 'Exec=AppRun' 'Exec=${pname}'
     cp -r ${appimageContents}/usr/share/icons $out/share
   '';
+  
+  # wrapType2 does not passthru pname+version
+  passthru.version = version;
 
   meta = with lib; {
     description = "Agent is the configuration application of the Ultimate Hacking Keyboard";
diff --git a/pkgs/os-specific/linux/uhk-udev-rules/default.nix b/pkgs/os-specific/linux/uhk-udev-rules/default.nix
index c6b06612de5a..bcb7799731f6 100644
--- a/pkgs/os-specific/linux/uhk-udev-rules/default.nix
+++ b/pkgs/os-specific/linux/uhk-udev-rules/default.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation {
   pname = "uhk-udev-rules";
-  inherit (uhk-agent)version;
+  inherit (uhk-agent) version;
 
   dontUnpack = true;
   dontBuild = true;
