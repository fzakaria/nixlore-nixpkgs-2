From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/tsm-client: migrate to freeform settings (RFC42)
Date: Thu, 21 Sep 2023 02:04:45 +0000
Message-ID: <253428.rc1332358269@nixpkgs.nixlore.dev>
In-Reply-To: <253428.patch.20a9a21b246c@nixpkgs.nixlore.dev>
References: <253428@nixpkgs.nixlore.dev> <253428.patch.20a9a21b246c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253428#discussion_r1332358269
X-GitHub-Login: Majiir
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

Did you consider adding a `settings` option on the server submodule, rather than commingling the freeform options with the existing ones? It might eliminate the need to ignore options here and simplify logic in a few places.
