From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: Move database options into freeForm settings
Date: Mon, 24 Jul 2023 15:47:12 +0000
Message-ID: <245155.rc1272447486@nixpkgs.nixlore.dev>
In-Reply-To: <245155.r1543779879@nixpkgs.nixlore.dev>
References: <245155@nixpkgs.nixlore.dev> <245155.r1543779879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245155#discussion_r1272447486
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -106,6 +106,10 @@
>    - If [`system.stateVersion`](#opt-system.stateVersion) is >=23.05, `pkgs.nextcloud26` will be installed by default.
>    - Please note that an upgrade from v25 (or older) to v27 directly is not possible. Please upgrade to `nextcloud26` (or earlier) first. Nextcloud prohibits skipping major versions while upgrading. You can upgrade by declaring [`services.nextcloud.package = pkgs.nextcloud26;`](options.html#opt-services.nextcloud.package).
>  
> +- Following options of the Nextcloud module got moved into a new namespace and should be migrated:
> + - Convered by `extraOptions` now: `logLevel` (now `extraOptions.loglevel`), `logType` (`extraOptions.log_type`), `defaultPhoneRegion` (`extraOptions.default_phone_region`), `overwriteProtocol` (`extraOptions.overwriteProtocol`), `skeletonDirectory` (`extraOptions.skeletondirectory`), `globalProfiles` (`extraOptions.profile.enabled`), `extraTrustedDomains` (`extraOptions.trusted_domains`) and `trustedProxies` (`èxtraOptions.trusted_proxies`).
> + - Moved into `database` namespace: `config.dbtype` (now `database.type`), `config.dbname` (`database.name`), `config.dbuser` (`database.user`), `config.dbpassFile` (`database.passFile`), `config.dbhost` (`database.host`), `config.dbport` (`database.port`), `config.dbtableüprefix` (`database.tableprefix`).

Typo?
```suggestion
 - Moved into `database` namespace: `config.dbtype` (now `database.type`), `config.dbname` (`database.name`), `config.dbuser` (`database.user`), `config.dbpassFile` (`database.passFile`), `config.dbhost` (`database.host`), `config.dbport` (`database.port`), `config.dbtableprefix` (`database.tableprefix`).
```
