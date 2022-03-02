From: "Dominique Martinet" <asmadeus@codewreck.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prosody: add cloud_notify_encrypted module
Date: Wed, 02 Mar 2022 14:13:14 +0000
Message-ID: <162491.patch.0514b9abe469@nixpkgs.nixlore.dev>
In-Reply-To: <162491@nixpkgs.nixlore.dev>
References: <162491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162491/commits/0514b9abe4690b7821fe0dbd9b406ed4b38fbf5f
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/prosody.nix | 6 ++++++
 pkgs/servers/xmpp/prosody/default.nix         | 3 ++-
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
index 42596ccfefd9..eb9e1774c346 100644
--- a/nixos/modules/services/networking/prosody.nix
+++ b/nixos/modules/services/networking/prosody.nix
@@ -92,6 +92,12 @@ let
       description = "Push notifications to inform users of new messages or other pertinent information even when they have no XMPP clients online";
     };
 
+    cloud_notify_encrypted = mkOption {
+      type = types.bool;
+      default = true;
+      description = "Push notifications to inform users of new messages or other pertinent information even when they have no XMPP clients online";
+    };
+
     pep = mkOption {
       type = types.bool;
       default = true;
diff --git a/pkgs/servers/xmpp/prosody/default.nix b/pkgs/servers/xmpp/prosody/default.nix
index 637ceb3c917e..a8ad25c1ca38 100644
--- a/pkgs/servers/xmpp/prosody/default.nix
+++ b/pkgs/servers/xmpp/prosody/default.nix
@@ -14,7 +14,7 @@ with lib;
 
 let
   luaEnv = lua.withPackages(p: with p; [
-      luasocket luasec luaexpat luafilesystem luabitop luadbi-sqlite3
+      luasocket luasec luaexpat luafilesystem luabitop luadbi-sqlite3 luaossl
     ]
     ++ lib.optional withLibevent p.luaevent
     ++ lib.optional withDBI p.luadbi
@@ -30,6 +30,7 @@ stdenv.mkDerivation rec {
   nixosModuleDeps = [
     "bookmarks"
     "cloud_notify"
+    "cloud_notify_encrypted"
     "vcard_muc"
     "smacks"
     "http_upload"
