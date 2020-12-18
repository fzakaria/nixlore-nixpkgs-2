From: =?utf-8?q?M=C3=A1rton_Boros?= <martonboros@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant: fix build
Date: Fri, 18 Dec 2020 22:00:39 +0000
Message-ID: <107171.patch.4f08696a45a2@nixpkgs.nixlore.dev>
In-Reply-To: <107171@nixpkgs.nixlore.dev>
References: <107171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107171/commits/4f08696a45a21c09cff39445b593d973ece77d82
X-GitHub-Login: brainrake
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 4cfc6ed84bb9..9192824d98d3 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -29,6 +29,10 @@ let
     (mkOverride "yarl" "1.4.2"
       "0jzpgrdl6415zzl8js7095q8ks14555lhgxah76mimffkr39rkaq")
 
+    # Pinned, because hass-nabucasa 0.37.2 needs attrs < 20.3
+    (mkOverride "attrs" "20.2.0"
+      "152m77pcxkfwi0l8r0iwn859jx6gsqvxss1nbm6x7qcypgdlvd96")
+
     # hass-frontend does not exist in python3.pkgs
     (self: super: {
       hass-frontend = self.callPackage ./frontend.nix { };
