From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prosody: add cloud_notify_encrypted module
Date: Fri, 01 Aug 2025 00:41:38 +0000
Message-ID: <213320.c3141754825@nixpkgs.nixlore.dev>
In-Reply-To: <213320@nixpkgs.nixlore.dev>
References: <213320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213320#issuecomment-3141754825
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would be up for one option to enable the entirety of options required for this:

``` 
prosody = {
  package = pkgs.prosody.override {
    withCommunityModules = [
      "cloud_notify_encrypted"
      "cloud_notify_filters"
      "cloud_notify_extensions"
      "cloud_notify_priority_tag"
      "muc_offline_delivery"
    ];
  };
  modules = {
    carbons = true;
    mam = true;
    smacks = true;
  };
  extraModules = [ "cloud_notify_extensions" ];
};
```

Also for https://modules.prosody.im/mod_cloud_notify_extensions.html we need https://modules.prosody.im/mod_muc_offline_delivery.html which would diff to:

```diff
--- a/nixos/modules/services/networking/prosody.nix
+++ b/nixos/modules/services/networking/prosody.nix
@@ -381,6 +381,16 @@
           default = false;
           description = "Allow rooms to be moderated";
         };
+        offline_delivery = mkOption {
+          type = types.bool;
+          default = false;
+          description = ''
+            This module implements support for sending messages in a MUC to affiliated users who are not in the room.
+            This is a custom extension by Tigase to allow push notifications from MUCs to users who are not currently connected.
+
+            This module is recommend for mod_cloud_notify_extensions.
+          '';
+        };
         vcard_muc = mkOption {
           type = types.bool;
           default = true;
@@ -942,7 +952,7 @@

         ${lib.concatMapStrings (muc: ''
           Component ${toLua muc.domain} "muc"
-              modules_enabled = { "muc_mam",${optionalString muc.vcard_muc '' "vcard_muc",''}${optionalString muc.allowners_muc '' "muc_allowners",''}${optionalString muc.muc_moderation '' "muc_moderation";''} }
+              modules_enabled = { "muc_mam",${optionalString muc.vcard_muc '' "vcard_muc",''}${optionalString muc.allowners_muc '' "muc_allowners",''}${optionalString muc.muc_moderation '' "muc_moderation";''}${optionalString muc.offline_delivery '' "muc_offline_delivery",''} }
               name = ${toLua muc.name}
               restrict_room_creation = ${toLua muc.restrictRoomCreation}
               max_history_messages = ${toLua muc.maxHistoryMessages}
```

Please let me know what do you think and what I missed.
