From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/atuin: fix `database.createLocally`, harden systemd unit
Date: Thu, 27 Jul 2023 20:38:06 +0000
Message-ID: <245605.rc1276795819@nixpkgs.nixlore.dev>
In-Reply-To: <245605.rc1276694485@nixpkgs.nixlore.dev>
References: <245605@nixpkgs.nixlore.dev> <245605.rc1276694485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245605#discussion_r1276795819
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/atuin.nix b/nixos/modules/services/misc/atuin.nix
> @@ -73,28 +83,63 @@ in
> [...]
>        environment = {
>          ATUIN_HOST = cfg.host;
>          ATUIN_PORT = toString cfg.port;
>          ATUIN_MAX_HISTORY_LENGTH = toString cfg.maxHistoryLength;
> -        ATUIN_OPEN_REGISTRATION = boolToString cfg.openRegistration;
> -        ATUIN_DB_URI =  mkIf cfg.database.createLocally "postgresql:///atuin";
> +        ATUIN_OPEN_REGISTRATION = lib.boolToString cfg.openRegistration;
> +        ATUIN_DB_URI = cfg.database.uri;

Yep! No worries. It's nice to clear up any confusion, could've been the case that SQLite actually was supported and I'd accidentally removed support here :smile:
