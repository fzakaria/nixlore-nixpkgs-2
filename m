From: "Julian Lazaras" <umbrasdracodominus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] added debug functionality to hostapd for config errors
Date: Wed, 16 Aug 2023 17:35:19 +0000
Message-ID: <249579.patch.b7d7f1e3a5e0@nixpkgs.nixlore.dev>
In-Reply-To: <249579@nixpkgs.nixlore.dev>
References: <249579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249579/commits/b7d7f1e3a5e09380a01fde50220adf53bbb4dfa2
X-GitHub-Login: divinusdracodominus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/hostapd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
index 4ec066c2ec97..76826cf7cca6 100644
--- a/nixos/modules/services/networking/hostapd.nix
+++ b/nixos/modules/services/networking/hostapd.nix
@@ -1237,7 +1237,7 @@ in {
       preStart = concatStringsSep "\n" (mapAttrsToList makeRadioRuntimeFiles cfg.radios);
 
       serviceConfig = {
-        ExecStart = "${cfg.package}/bin/hostapd ${concatStringsSep " " runtimeConfigFiles}";
+        ExecStart = "${cfg.package}/bin/hostapd -dd ${concatStringsSep " " runtimeConfigFiles}";
         Restart = "always";
         ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
         RuntimeDirectory = "hostapd";
