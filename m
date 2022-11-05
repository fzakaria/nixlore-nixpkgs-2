From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add per-user groups by default
Date: Sat, 05 Nov 2022 19:55:32 +0000
Message-ID: <199705.rc1014715124@nixpkgs.nixlore.dev>
In-Reply-To: <199705.patch.dffdcfd44403@nixpkgs.nixlore.dev>
References: <199705@nixpkgs.nixlore.dev> <199705.patch.dffdcfd44403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199705#discussion_r1014715124
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -117,7 +118,7 @@ let
>        group = mkOption {
>          type = types.str;
>          apply = x: assert (builtins.stringLength x < 32 || abort "Group name '${x}' is longer than 31 characters which is not allowed!"); x;
> -        default = "";
> +        default = name;

Please also add a `defaultText` for the manual, and mention the behavior change across `stateVersion`.
