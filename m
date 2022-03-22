From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hostapd: pin config file to known path
Date: Tue, 22 Mar 2022 20:48:17 +0000
Message-ID: <165326.patch.86d0638e11c9@nixpkgs.nixlore.dev>
In-Reply-To: <165326@nixpkgs.nixlore.dev>
References: <165326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165326/commits/86d0638e11c93edcc6f85d50ff0b6b747bfe8416
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it easier to check the differences of this config file
between two system derivations.
---
 nixos/modules/services/networking/hostapd.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
index f719ff59cc7f..3c794f85a2c0 100644
--- a/nixos/modules/services/networking/hostapd.nix
+++ b/nixos/modules/services/networking/hostapd.nix
@@ -201,6 +201,8 @@ in
 
     services.udev.packages = optional (cfg.countryCode != null) [ pkgs.crda ];
 
+    environment.etc."hostapd/hostapd.conf".source = configFile;
+
     systemd.services.hostapd =
       { description = "hostapd wireless AP";
 
@@ -211,7 +213,7 @@ in
         wantedBy = [ "multi-user.target" ];
 
         serviceConfig =
-          { ExecStart = "${pkgs.hostapd}/bin/hostapd ${configFile}";
+          { ExecStart = "${pkgs.hostapd}/bin/hostapd /etc/hostapd/hostapd.conf";
             Restart = "always";
           };
       };
