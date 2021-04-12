From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] nixos/peertube: init service
Date: Mon, 12 Apr 2021 20:34:46 +0000
Message-ID: <119262.patch.c3f9e0a9df72@nixpkgs.nixlore.dev>
In-Reply-To: <119262@nixpkgs.nixlore.dev>
References: <119262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119262/commits/c3f9e0a9df728de1b167bf759e39e1e57388eeec
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/peertube.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
index 86b05e2c2931..92eaa9dd9df1 100644
--- a/nixos/modules/services/web-apps/peertube.nix
+++ b/nixos/modules/services/web-apps/peertube.nix
@@ -9,7 +9,7 @@ let
 
     webserver:
       https: ${toString (if cfg.enableWebHttps then "true" else "false")}
-      hostname: '${cfg.LocalDomain}'
+      hostname: '${cfg.localDomain}'
       port: ${toString cfg.listenWeb}
 
     database:
@@ -87,7 +87,7 @@ in {
 
     localDomain = lib.mkOption {
       type = lib.types.str;
-      default = "example.com";
+      example = "peertube.example.com";
       description = "The domain serving your PeerTube instance.";
     };
 
