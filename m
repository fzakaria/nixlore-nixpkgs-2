From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant: drop protobuf override
Date: Sat, 12 Sep 2020 23:11:30 +0000
Message-ID: <97870.patch.68c4099d7349@nixpkgs.nixlore.dev>
In-Reply-To: <97870@nixpkgs.nixlore.dev>
References: <97870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97870/commits/68c4099d7349236870e91eafd251edba245634c3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aioesphome was updated to 2.6.3 which requires protobuf>=3.12.2,<4.0.
---
 pkgs/servers/home-assistant/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 8f4d65066d06..17ce095e3938 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -35,13 +35,6 @@ let
     (mkOverride "bcrypt" "3.1.7"
       "0hhywhxx301cxivgxrpslrangbfpccc8y83qbwn1f57cab3nj00b")
 
-    # required by aioesphomeapi
-    (self: super: {
-      protobuf = super.protobuf.override {
-        protobuf = protobuf3_6;
-      };
-    })
-
     # hass-frontend does not exist in python3.pkgs
     (self: super: {
       hass-frontend = self.callPackage ./frontend.nix { };
