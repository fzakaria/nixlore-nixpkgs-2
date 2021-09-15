From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/unifi: fix after #133166
Date: Wed, 15 Sep 2021 16:41:33 +0000
Message-ID: <138027.patch.46f76372f381@nixpkgs.nixlore.dev>
In-Reply-To: <138027@nixpkgs.nixlore.dev>
References: <138027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138027/commits/46f76372f381aef50cc4a491d6b3bef70ecac288
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix                  | 2 +-
 nixos/modules/services/networking/unifi.nix | 4 ++++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 77575f322746..9accb891d7c8 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -529,7 +529,7 @@ in
       #ntp = 179; # unused
       zabbix = 180;
       #redis = 181; # unused, removed 2018-01-03
-      #unifi = 183; # unused
+      unifi = 183; # unused
       #uptimed = 184; # unused
       #zope2 = 185; # unused
       #ripple-data-api = 186; #unused
diff --git a/nixos/modules/services/networking/unifi.nix b/nixos/modules/services/networking/unifi.nix
index 2e320378cc9a..a65d38ba7c91 100644
--- a/nixos/modules/services/networking/unifi.nix
+++ b/nixos/modules/services/networking/unifi.nix
@@ -116,9 +116,13 @@ in
 
     users.users.unifi = {
       uid = config.ids.uids.unifi;
+      group = "unifi";
       description = "UniFi controller daemon user";
       home = "${stateDir}";
     };
+    users.groups.unifi = {
+      gid = config.ids.gids.unifi;
+    };
 
     networking.firewall = mkIf cfg.openPorts {
       # https://help.ubnt.com/hc/en-us/articles/218506997
