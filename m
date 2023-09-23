From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/tsm-client: migrate to freeform settings (RFC42)
Date: Sat, 23 Sep 2023 08:19:29 +0000
Message-ID: <253428.rc1334942295@nixpkgs.nixlore.dev>
In-Reply-To: <253428.rc1332358269@nixpkgs.nixlore.dev>
References: <253428@nixpkgs.nixlore.dev> <253428.rc1332358269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253428#discussion_r1334942295
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/tsm-client.nix b/nixos/modules/programs/tsm-client.nix
> @@ -243,7 +259,12 @@ let
> [...]
>      let
>        # drop special values that should not go into server config block
> -      attrs = removeAttrs serverCfg [ "servername" "genPasswd" ];
> +      attrs = removeAttrs serverCfg [ "servername" "genPasswd"
> +        # XXX migration code for freeform settings, these can be removed after 23.11:
> +        "assertions" "warnings"
> +        "extraConfig" "text"
> +        "name" "server" "port" "node" "passwdDir" "includeExclude"

Yes, but I don't think it's worth the effort: Most attribute keys listed here are due to the migration mechanism; as soon as the migration code gets removed, there are only two attributes left.  The `servername` is usually defined with the attribute key below `servers`.  So we would add another attribute set level only for a single option.
