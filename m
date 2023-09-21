From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/tsm-client: migrate to freeform settings (RFC42)
Date: Thu, 21 Sep 2023 01:34:57 +0000
Message-ID: <253428.rc1332344102@nixpkgs.nixlore.dev>
In-Reply-To: <253428.patch.20a9a21b246c@nixpkgs.nixlore.dev>
References: <253428@nixpkgs.nixlore.dev> <253428.patch.20a9a21b246c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253428#discussion_r1332344102
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/tsm-client.nix b/nixos/modules/programs/tsm-client.nix
> @@ -240,21 +187,54 @@ let
> [...]
> +      # drop special values that should not go into server config block
> +      attrs = removeAttrs serverCfg [ "servername" "genPasswd" ];
> +    in
> +      ''
> +        servername  ${servername}
> +        ${concatLines (concatLists (mapAttrsToList makeDsmSysLines attrs))}
> +      '';
> +

Did you look into using [`formats.keyValue`](https://github.com/NixOS/nixpkgs/blob/2cb6dc90acfa16a37c055f6786de06a031f12326/pkgs/pkgs-lib/formats.nix#L138)? It looks like it would need to be adapted to skip null values. That option would be a great addition to it anyway.
