From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: fix start services
Date: Wed, 26 Oct 2022 12:42:02 +0000
Message-ID: <197893.c1291975051@nixpkgs.nixlore.dev>
In-Reply-To: <197893@nixpkgs.nixlore.dev>
References: <197893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197893#issuecomment-1291975051
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error with this variant:
```diff
@@ -537,12 +534,11 @@ in {
     systemd.services.mastodon-web = {
       after = [ "network.target" "mastodon-init-dirs.service" ]
         ++ (if databaseActuallyCreateLocally then [ "postgresql.service" ] else [])
-        ++ (if cfg.automaticMigrations then [ "mastodon-init-db.service" ] else []);
+        ++ (lib.optional cfg.automaticMigrations [ "mastodon-init-db.service" ]);
       requires = [ "mastodon-init-dirs.service" ]
         ++ (if databaseActuallyCreateLocally then [ "postgresql.service" ] else [])
         ++ (if cfg.automaticMigrations then [ "mastodon-init-db.service" ] else []);
```
```
error: A definition for option `nodes.server.systemd.services.mastodon-web.after."[definition 1-entry 4]"' is not of type `string matching the pattern [a-zA-Z0-9@%:_.\-]+[.](service|socket|device|mount|automount|swap|target|path|timer|scope|slice)'. Definition values:
       - In `/home/user/works/src-nix/nixpkgs/nixos/modules/services/web-apps/mastodon.nix':
           [
             "mastodon-init-db.service"
           ]
(use '--show-trace' to show detailed location information)

```
