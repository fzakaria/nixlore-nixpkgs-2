From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prosody: add cloud_notify_encrypted module
Date: Fri, 01 Aug 2025 21:45:46 +0000
Message-ID: <213320.rc2248919601@nixpkgs.nixlore.dev>
In-Reply-To: <213320.rc2246615369@nixpkgs.nixlore.dev>
References: <213320@nixpkgs.nixlore.dev> <213320.rc2246615369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213320#discussion_r2248919601
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/xmpp/prosody/default.nix b/pkgs/servers/xmpp/prosody/default.nix
> @@ -30,6 +30,7 @@ let
>        luabitop
>        luadbi-sqlite3
>        luaunbound
> +      luaossl

master is still at 0.12.5 so we still require this :/

To clarify your poitn about withExtraLuaPackages, you suggest that if any muc's offline_delivery option is set then the nixos module overrides cfg.packages default value to a pkgs.prosody.override with extra lua packages/community modules?

That'd mean the package isn't cached, but prosody isn't too bad so I guess it's fine; I'm just more used to seeing packages provide all the features required by what the nixos module might need and have the module toggle these by config. (that and I'm not sure how to override the default package actually, if you say it's possible I'll look at other modules if I can find an example)

(only ran nixosTests.prosody with/without the option)
```diff
diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
index f4d9172bab3f..ad28351007cf 100644
--- a/nixos/modules/services/networking/prosody.nix
+++ b/nixos/modules/services/networking/prosody.nix
@@ -381,6 +381,11 @@ let
           default = true;
           description = "Adds the ability to set vCard for Multi User Chat rooms";
         };
+        offline_delivery = mkOption {
+          type = types.bool;
+          default = false;
+          description = "This module implements support for sending messages in a MUC to affiliated users who are not in the room.";
+        };
 
         # Extra parameters. Defaulting to prosody default values.
         # Adding them explicitly to make them visible from the options
@@ -905,6 +910,13 @@ in
           )}
           ${lib.concatStringsSep "\n" (map (x: "${toLua x};") cfg.package.communityModules)}
           ${lib.concatStringsSep "\n" (map (x: "${toLua x};") cfg.extraModules)}
+          ${lib.optionalString (lib.any (muc: muc.offline_delivery) cfg.muc) ''
+            "cloud_notify_encrypted";
+            "cloud_notify_filters";
+            "cloud_notify_extensions";
+            "cloud_notify_priority_tag";
+            "muc_offline_delivery";
+          ''}
         };
 
         disco_items = {
@@ -937,7 +949,7 @@ in
 
         ${lib.concatMapStrings (muc: ''
           Component ${toLua muc.domain} "muc"
-              modules_enabled = { "muc_mam"; ${optionalString muc.vcard_muc ''"vcard_muc";''} ${optionalString muc.allowners_muc ''"muc_allowners";''}  }
+              modules_enabled = { "muc_mam"; ${optionalString muc.vcard_muc ''"vcard_muc";''} ${optionalString muc.allowners_muc ''"muc_allowners";''} ${optionalString muc.offline_delivery ''"muc_offline_delivery",''} }
               name = ${toLua muc.name}
               restrict_room_creation = ${toLua muc.restrictRoomCreation}
               max_history_messages = ${toLua muc.maxHistoryMessages}
diff --git a/nixos/tests/xmpp/prosody.nix b/nixos/tests/xmpp/prosody.nix
index 0183e876803e..3b25c8c8036d 100644
--- a/nixos/tests/xmpp/prosody.nix
+++ b/nixos/tests/xmpp/prosody.nix
@@ -87,6 +87,7 @@ import ../make-test-python.nix {
           muc = [
             {
               domain = "conference.example.com";
+              offline_delivery = true;
             }
           ];
           uploadHttp = {
diff --git a/pkgs/servers/xmpp/prosody/default.nix b/pkgs/servers/xmpp/prosody/default.nix
index 997716a8928f..f92bafa370f3 100644
--- a/pkgs/servers/xmpp/prosody/default.nix
+++ b/pkgs/servers/xmpp/prosody/default.nix
@@ -30,6 +30,8 @@ let
       luabitop
       luadbi-sqlite3
       luaunbound
+      # no longer needed after 0.13
+      luaossl
     ]
     ++ lib.optional withDBI p.luadbi
     ++ withExtraLuaPackages p
@@ -45,6 +47,12 @@ stdenv.mkDerivation rec {
     "cloud_notify"
     "vcard_muc"
     "http_upload"
+    # These are only enabled if muc.offline_delivery is set
+    "cloud_notify_encrypted"
+    "cloud_notify_filters"
+    "cloud_notify_extensions"
+    "cloud_notify_priority_tag"
+    "muc_offline_delivery"
   ];
   src = fetchurl {
     url = "https://prosody.im/downloads/source/${pname}-${version}.tar.gz";
```


What do you think?
