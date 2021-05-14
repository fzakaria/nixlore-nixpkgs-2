From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mastodon: 3.3.0 -> 3.4.0
Date: Fri, 14 May 2021 06:52:28 +0000
Message-ID: <122287.c841051452@nixpkgs.nixlore.dev>
In-Reply-To: <122287@nixpkgs.nixlore.dev>
References: <122287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122287#issuecomment-841051452
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erictapen maybe should add automatic clearing of the cache after the update?
```diff
diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
index f211fa2afad..d29c5abf786 100644
--- a/nixos/modules/services/web-apps/mastodon.nix
+++ b/nixos/modules/services/web-apps/mastodon.nix
@@ -484,10 +484,11 @@ in {
                 join pg_namespace s on s.oid = c.relnamespace \
                 where s.nspname not in ('pg_catalog', 'pg_toast', 'information_schema') \
                 and s.nspname not like 'pg_temp%';" | sed -n 3p` -eq 0 ]; then
-          SAFETY_ASSURED=1 rake db:schema:load
+          SAFETY_ASSURED=1 rails db:schema:load
           rake db:seed
         else
-          rake db:migrate
+          rails db:migrate
+          tootctl cache clear
         fi
       '' +  lib.optionalString (!databaseActuallyCreateLocally) ''
         rm $PGPASSFILE

```
