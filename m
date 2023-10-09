From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/prosody: fixup some defaults
Date: Mon, 09 Oct 2023 15:09:21 +0000
Message-ID: <260006.patch.8cdfaf5e62a4@nixpkgs.nixlore.dev>
In-Reply-To: <260006@nixpkgs.nixlore.dev>
References: <260006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260006/commits/8cdfaf5e62a455311c66b153dca4439e934c8a93
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/prosody.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
index 8a48f329e99a..7591d59aad4c 100644
--- a/nixos/modules/services/networking/prosody.nix
+++ b/nixos/modules/services/networking/prosody.nix
@@ -146,8 +146,8 @@ in
           module = "http_upload";
           # these values are to preserve compatibility with this module pre nixos 23.11
           settings = {
-            http_upload_file_size_limit = cfg.uploadHttp.uploadFileSizeLimit or "50 * 1024 * 1024";
-            http_upload_expire_after = cfg.uploadHttp.uploadExpireAfter or "60 * 60 * 24 * 7";
+            http_upload_file_size_limit = cfg.uploadHttp.uploadFileSizeLimit or 50 * 1024 * 1024;
+            http_upload_expire_after = cfg.uploadHttp.uploadExpireAfter or 60 * 60 * 24 * 7;
             http_upload_path = cfg.uploadHttp.httpUploadPath or "/var/lib/prosody";
           } // optionalAttrs (cfg.uploadHttp ? userQuota) {
             http_upload_quota = cfg.uploadHttp.userQuota;
@@ -165,7 +165,7 @@ in
           settings = {
             modules_enabled = optionals (muc.vcard_muc or true) [ "vcard_muc" ];
             name = muc.name or "Prosody Chatrooms";
-            restrict_room_creation = muc.restrictRoomCreation or false;
+            restrict_room_creation = muc.restrictRoomCreation or "local";
             max_history_messages = muc.maxHistoryMessages or 20;
             muc_room_locking = muc.roomLocking or true;
             muc_room_lock_timeout = muc.roomLockTimeout or 300;
@@ -550,7 +550,7 @@ in
     ;
 
     services.prosody.settings = {
-      log = mkDefault { warn = "*syslog"; error = "*syslog"; };
+      log = mkDefault "*syslog";
       data_path = mkForce cfg.dataDir;
       network_backend = "event";
       pidfile = "/run/prosody/prosody.pid";
