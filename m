From: "Dominique Martinet" <asmadeus@codewreck.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] prosody: add cloud_notify_encrypted module
Date: Sun, 29 Jan 2023 07:51:22 +0000
Message-ID: <213320.patch.9513399dc758@nixpkgs.nixlore.dev>
In-Reply-To: <213320@nixpkgs.nixlore.dev>
References: <213320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213320/commits/9513399dc7584fb4e158d071942dabf6b4d3266d
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/prosody.nix | 9 +++++++++
 pkgs/servers/xmpp/prosody/default.nix         | 2 ++
 2 files changed, 11 insertions(+)

diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
index f4d9172bab3f..008d325081aa 100644
--- a/nixos/modules/services/networking/prosody.nix
+++ b/nixos/modules/services/networking/prosody.nix
@@ -99,6 +99,15 @@ let
       description = "Push notifications to inform users of new messages or other pertinent information even when they have no XMPP clients online";
     };
 
+    cloud_notify_encrypted = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Include encrypted text within cloud notifications for message preview with Siskin IM.
+        See <https://xeps.tigase.net/docs/push-notifications/encrypt/> for details.
+      '';
+    };
+
     pep = mkOption {
       type = types.bool;
       default = true;
diff --git a/pkgs/servers/xmpp/prosody/default.nix b/pkgs/servers/xmpp/prosody/default.nix
index 997716a8928f..e62967041d4e 100644
--- a/pkgs/servers/xmpp/prosody/default.nix
+++ b/pkgs/servers/xmpp/prosody/default.nix
@@ -30,6 +30,7 @@ let
       luabitop
       luadbi-sqlite3
       luaunbound
+      luaossl
     ]
     ++ lib.optional withDBI p.luadbi
     ++ withExtraLuaPackages p
@@ -43,6 +44,7 @@ stdenv.mkDerivation rec {
   # default setup.
   nixosModuleDeps = [
     "cloud_notify"
+    "cloud_notify_encrypted"
     "vcard_muc"
     "http_upload"
   ];
