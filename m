From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/options: Add more options to mkPackageOption
Date: Sat, 25 Feb 2023 21:34:55 +0000
Message-ID: <161084.rc1117982420@nixpkgs.nixlore.dev>
In-Reply-To: <161084.rc1117968365@nixpkgs.nixlore.dev>
References: <161084@nixpkgs.nixlore.dev> <161084.rc1117968365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161084#discussion_r1117982420
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -129,20 +135,44 @@ rec {
> [...]
> -        type = lib.types.package;
> -        description = "The ${name} package to use.";
> -        default = attrByPath default'
> -          (throw "${concatStringsSep "." default'} cannot be found in pkgs") pkgs;
> -        defaultText = literalExpression ("pkgs." + concatStringsSep "." default');
> +        inherit type defaultText;
> +        description = "The ${name'} package to use."
> +          + (if extraDescription == "" then "" else " ") + extraDescription;

How do you mean respect this? It just forwards the arguments. Do you mean it should mention it in the documentation?
