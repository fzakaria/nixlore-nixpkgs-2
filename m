From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/options: Add more options to mkPackageOption
Date: Mon, 16 Jan 2023 11:50:47 +0000
Message-ID: <161084.rc1071153699@nixpkgs.nixlore.dev>
In-Reply-To: <161084.rc1055698343@nixpkgs.nixlore.dev>
References: <161084@nixpkgs.nixlore.dev> <161084.rc1055698343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161084#discussion_r1071153699
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -125,20 +131,42 @@ rec {
> [...]
> +        name' = if isList name then last name else name;
> +        nullDefault = default == null;
> +        default' = if isList default then default else [ default ];
> +        defaultPath = concatStringsSep "." default';
> +        defaultValue =
> +          if nullDefault then null
> +          else attrByPath default' (throw "${defaultPath} cannot be found in pkgs") pkgs;
> +        defaultText = if nullDefault then "null" else literalExpression ("pkgs." + defaultPath);

Done
