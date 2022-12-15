From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud-notify-push: init at 0.5.0
Date: Thu, 15 Dec 2022 23:29:55 +0000
Message-ID: <201780.rc1050234856@nixpkgs.nixlore.dev>
In-Reply-To: <201780.patch.bdb0566f8b78@nixpkgs.nixlore.dev>
References: <201780@nixpkgs.nixlore.dev> <201780.patch.bdb0566f8b78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201780#discussion_r1050234856
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud-notify_push.nix b/nixos/modules/services/web-apps/nextcloud-notify_push.nix
> @@ -0,0 +1,57 @@
> [...]
> +        SOCKET_PATH = cfg.socketPath;
> +        LOG = cfg.logLevel;
> +      };
> +      postStart = ''
> +        ${config.services.nextcloud.occ}/bin/nextcloud-occ notify_push:setup ${nextcloudUrl}/push
> +      '';
> +      serviceConfig = {
> +        ExecStart = "${cfg.package}/bin/notify_push --glob-config ${config.services.nextcloud.datadir}/config/config.php";

it seems like notify_push got sadly some problem with the way we try to bring passwords to the nextclouds config file, which is used when a [dbpassFile is given](https://github.com/NixOS/nixpkgs/blob/95ea5bb25473fd2bf2f19d8f68444712027ad5eb/nixos/modules/services/web-apps/nextcloud.nix#L834).

I got the following error
```
Dez 16 00:20:39 tank notify_push[42751]: Error: php_literal_parser::unexpected_token
Dez 16 00:20:39 tank notify_push[42751]:   × Error while parsing nextcloud config.php
Dez 16 00:20:39 tank notify_push[42751]:   ╰─▶ Error while parsing '/persist/var/lib/nextcloud/config/
Dez 16 00:20:39 tank notify_push[42751]:       override.config.php':
Dez 16 00:20:39 tank notify_push[42751]:       No valid token found, expected one of boolean literal, integer literal,
Dez 16 00:20:39 tank notify_push[42751]:       float literal, string literal, 'null', 'array' or '['
Dez 16 00:20:39 tank notify_push[42751]:     ╭─[18:1]
Dez 16 00:20:39 tank notify_push[42751]:  18 │
Dez 16 00:20:39 tank notify_push[42751]:  19 │   'dbpassword' => nix_read_secret(
Dez 16 00:20:39 tank notify_push[42751]:     ·                   ┬
Dez 16 00:20:39 tank notify_push[42751]:     ·                   ╰── Expected boolean literal, integer literal, float literal, string literal, 'null', 'array' or '['
Dez 16 00:20:39 tank notify_push[42751]:  20 │   "/run/agenix/nextcloud_db_file"
Dez 16 00:20:39 tank notify_push[42751]:     ╰────
```
whilst the following is the $CONFIG of the override.config.php
```
$CONFIG = [
  'apps_paths' => [
    
    [ 'path' => '/persist/var/lib/nextcloud/apps', 'url' => '/apps', 'writable' => false ],
    [ 'path' => '/persist/var/lib/nextcloud/store-apps', 'url' => '/store-apps', 'writable' => true ],
  ],
  
  'datadirectory' => '/persist/var/lib/nextcloud/data',
  'skeletondirectory' => '',
  
  'log_type' => 'syslog',
  'loglevel' => '2',
  
  'dbname' => 'nextcloud',
  'dbhost' => '/run/postgresql',
  
  'dbuser' => 'nextcloud',
  
  'dbpassword' => nix_read_secret(
  "/run/agenix/nextcloud_db_file"
),

  'dbtype' => 'pgsql',
  'trusted_domains' => ["<some domain>"],
  'trusted_proxies' => ["<some ipv6>"],
  'default_phone_region' => 'DE',
  'profile.enabled' => false,
  
];

```
if not using `--global-config` as argument to enable the loading of the override its passing, but obviously then the overrides are kinda missing. funny enough that was working for me on my old setup (idk why).
Not exactly sure what to do here tbh.

**edit**: for my setup i can ofc just not set that, as postgres is accepting the nextcloud user also without password, but i am not sure if thats then the same if its a mysql.
