From: "Abdurrahman Hussain" <abdurrahman@hussain.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tailscale: honor config.networking.proxy.httpsProxy
Date: Tue, 13 Dec 2022 03:16:29 +0000
Message-ID: <205869.patch.fb2bf9887938@nixpkgs.nixlore.dev>
In-Reply-To: <205869@nixpkgs.nixlore.dev>
References: <205869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205869/commits/fb2bf9887938520e6350f19bd070c4738ec0337a
X-GitHub-Login: abuibrahim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Abdurrahman Hussain <abdurrahman@hussain.rocks>
---
 nixos/modules/services/networking/tailscale.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
index 26997dd96013..553548fa7d7f 100644
--- a/nixos/modules/services/networking/tailscale.nix
+++ b/nixos/modules/services/networking/tailscale.nix
@@ -7,6 +7,7 @@ let
   firewallOn = config.networking.firewall.enable;
   rpfMode = config.networking.firewall.checkReversePath;
   isNetworkd = config.networking.useNetworkd;
+  httpsProxy = config.networking.proxy.httpsProxy;
   rpfIsStrict = rpfMode == true || rpfMode == "strict";
 in {
   meta.maintainers = with maintainers; [ danderson mbaillie twitchyliquid64 ];
@@ -60,6 +61,8 @@ in {
         ''"FLAGS=--tun ${lib.escapeShellArg cfg.interfaceName}"''
       ] ++ (lib.optionals (cfg.permitCertUid != null) [
         "TS_PERMIT_CERT_UID=${cfg.permitCertUid}"
+      ]) ++ (lib.optionals (httpsProxy != null) [
+        "HTTPS_PROXY=${httpsProxy}"
       ]);
       # Restart tailscaled with a single `systemctl restart` at the
       # end of activation, rather than a `stop` followed by a later
