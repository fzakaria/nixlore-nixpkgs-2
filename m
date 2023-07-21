From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: Move options into now freeForm extraOptions
Date: Fri, 21 Jul 2023 17:23:37 +0000
Message-ID: <212430.rc1270914343@nixpkgs.nixlore.dev>
In-Reply-To: <212430.patch.dd8c96379f07@nixpkgs.nixlore.dev>
References: <212430@nixpkgs.nixlore.dev> <212430.patch.dd8c96379f07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212430#discussion_r1270914343
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -853,11 +852,7 @@ in {
> [...]
> -              'skeletondirectory' => '${cfg.skeletonDirectory}',
>                ${optionalString cfg.caching.apcu "'memcache.local' => '\\OC\\Memcache\\APCu',"}
> -              'log_type' => '${cfg.logType}',
> -              'loglevel' => '${builtins.toString cfg.logLevel}',
> -              ${optionalString (c.overwriteProtocol != null) "'overwriteprotocol' => '${c.overwriteProtocol}',"}
>                ${optionalString (c.dbname != null) "'dbname' => '${c.dbname}',"}
>                ${optionalString (c.dbhost != null) "'dbhost' => '${c.dbhost}',"}
>                ${optionalString (c.dbport != null) "'dbport' => '${toString c.dbport}',"}

Can't we switch these things over as well?
