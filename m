From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: Document `_module.args`
Date: Thu, 24 Mar 2022 13:23:45 +0000
Message-ID: <165540.rc834302033@nixpkgs.nixlore.dev>
In-Reply-To: <165540.rc834180555@nixpkgs.nixlore.dev>
References: <165540@nixpkgs.nixlore.dev> <165540.rc834180555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165540#discussion_r834302033
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -153,8 +154,74 @@ rec {
> [...]
> -            description = "Arguments passed to each module.";
> +            # Only render documentation once at the root of the option tree,
> +            # not for all individual submodules.
> +            internal = prefix != [];
> +            example = literalExpression ''
> +              {
> +                unstable = import nixpkgs {};
> +                myLib = { addOne = x: x + 1; };

Do you have suggestions for better examples? Or should we drop examples completely?
