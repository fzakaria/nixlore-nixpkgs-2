From: "Dominique Martinet" <asmadeus@codewreck.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prosody: also enable cloud_notify_priority_tag/cloud_notify_filters
Date: Sun, 29 Jan 2023 07:51:23 +0000
Message-ID: <213320.patch.8403387352a9@nixpkgs.nixlore.dev>
In-Reply-To: <213320@nixpkgs.nixlore.dev>
References: <213320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213320/commits/8403387352a94cc8889ab3b9555af6ceb4d3390b
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/prosody.nix | 18 ++++++++++++++++++
 pkgs/servers/xmpp/prosody/default.nix         |  2 ++
 2 files changed, 20 insertions(+)

diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
index 008d325081aa..87e8d8f12bf6 100644
--- a/nixos/modules/services/networking/prosody.nix
+++ b/nixos/modules/services/networking/prosody.nix
@@ -108,6 +108,24 @@ let
       '';
     };
 
+    cloud_notify_priority_tag = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Include a priority tag within cloud notifications for e.g. calls with Sisikin IM.
+        See <https://xeps.tigase.net/docs/push-notifications/priority/> for details.
+      '';
+    };
+
+    cloud_notify_filters = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Allow filtering cloud notifications so e.g. unknown senders will not trigger a cloud message on Siskin IM.
+        See <https://xeps.tigase.net/docs/push-notifications/filters/unknown-senders/> for details.
+      '';
+    };
+
     pep = mkOption {
       type = types.bool;
       default = true;
diff --git a/pkgs/servers/xmpp/prosody/default.nix b/pkgs/servers/xmpp/prosody/default.nix
index e62967041d4e..b44c5b268354 100644
--- a/pkgs/servers/xmpp/prosody/default.nix
+++ b/pkgs/servers/xmpp/prosody/default.nix
@@ -45,6 +45,8 @@ stdenv.mkDerivation rec {
   nixosModuleDeps = [
     "cloud_notify"
     "cloud_notify_encrypted"
+    "cloud_notify_priority_tag"
+    "cloud_notify_filters"
     "vcard_muc"
     "http_upload"
   ];
