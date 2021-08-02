From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Apply suggestions from code review
Date: Mon, 02 Aug 2021 14:12:09 +0000
Message-ID: <132420.patch.24ebf8cbb530@nixpkgs.nixlore.dev>
In-Reply-To: <132420@nixpkgs.nixlore.dev>
References: <132420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132420/commits/24ebf8cbb530d782edb00d6907ea9ceba82262ec
X-GitHub-Login: ngiger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/uhk-agent/default.nix      | 6 ++----
 pkgs/os-specific/linux/uhk-udev-rules/default.nix | 3 ++-
 2 files changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/uhk-agent/default.nix b/pkgs/os-specific/linux/uhk-agent/default.nix
index 31ae768a53a2..6b116f769098 100644
--- a/pkgs/os-specific/linux/uhk-agent/default.nix
+++ b/pkgs/os-specific/linux/uhk-agent/default.nix
@@ -2,7 +2,6 @@
 let
   pname = "uhk-agent";
   version = "1.5.17";
-  name = "${pname}-${version}";
   src = fetchurl {
     url = "https://github.com/UltimateHackingKeyboard/agent/releases/download/v${version}/UHK.Agent-${version}-linux-x86_64.AppImage";
     name = "${name}.AppImage";
@@ -14,12 +13,12 @@ let
     inherit src;
   };
 in appimageTools.wrapType2 {
-  inherit pname src name;
+  inherit pname version src;
 
   extraPkgs = pkgs: with pkgs; [ polkit udev ];
 
   extraInstallCommands = ''
-    mv $out/bin/${name} $out/bin/${pname}
+    mv $out/bin/${pname}-${version} $out/bin/${pname}
 
     install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
     install -m 644 -D ${appimageContents}/resources/rules/50-uhk60.rules $out/rules/50-uhk60.rules
@@ -32,7 +31,6 @@ in appimageTools.wrapType2 {
     description = "Agent is the configuration application of the Ultimate Hacking Keyboard";
     homepage = "https://github.com/UltimateHackingKeyboard/agent";
     license = licenses.unfreeRedistributable;
-    version = version;
     maintainers = with maintainers; [ ngiger ];
     platforms = [ "x86_64-linux" ];
   };
diff --git a/pkgs/os-specific/linux/uhk-udev-rules/default.nix b/pkgs/os-specific/linux/uhk-udev-rules/default.nix
index 00bd4a483921..c6b06612de5a 100644
--- a/pkgs/os-specific/linux/uhk-udev-rules/default.nix
+++ b/pkgs/os-specific/linux/uhk-udev-rules/default.nix
@@ -2,7 +2,8 @@
 
 stdenv.mkDerivation {
   pname = "uhk-udev-rules";
-  version = uhk-agent.meta.version;
+  inherit (uhk-agent)version;
+
   dontUnpack = true;
   dontBuild = true;
   installPhase = ''
