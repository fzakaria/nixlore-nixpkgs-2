From: "Patrick Jackson" <patrick@jackson.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mullvad-vpn: change dependency for the daemon to pkg mullvad
Date: Tue, 13 Sep 2022 15:57:10 +0000
Message-ID: <191082.patch.595eedc77da1@nixpkgs.nixlore.dev>
In-Reply-To: <191082@nixpkgs.nixlore.dev>
References: <191082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191082/commits/595eedc77da1523eab13acacf8862a66b432daec
X-GitHub-Login: arcuru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/mullvad-vpn.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/mullvad-vpn.nix b/nixos/modules/services/networking/mullvad-vpn.nix
index ca60682b4b8b..42d55056084d 100644
--- a/nixos/modules/services/networking/mullvad-vpn.nix
+++ b/nixos/modules/services/networking/mullvad-vpn.nix
@@ -39,7 +39,7 @@ with lib;
       startLimitBurst = 5;
       startLimitIntervalSec = 20;
       serviceConfig = {
-        ExecStart = "${pkgs.mullvad-vpn}/bin/mullvad-daemon -v --disable-stdout-timestamps";
+        ExecStart = "${pkgs.mullvad}/bin/mullvad-daemon -v --disable-stdout-timestamps";
         Restart = "always";
         RestartSec = 1;
       };
