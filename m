From: "ehllie" <ehllie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages: add aliases
Date: Sat, 06 May 2023 10:37:04 +0000
Message-ID: <229639.rc1186678093@nixpkgs.nixlore.dev>
In-Reply-To: <229639.rc1186458746@nixpkgs.nixlore.dev>
References: <229639@nixpkgs.nixlore.dev> <229639.rc1186458746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229639#discussion_r1186678093
X-GitHub-Login: ehllie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
> @@ -0,0 +1,38 @@
> [...]
> +      dontDistribute alias
> +    else alias;
> +
> +  # Make sure that we are not shadowing something from node-packages.nix.
> +  checkInPkgs = n: alias:
> +    if builtins.hasAttr n super
> +    then throw "Alias ${n} is still in node-packages.nix"
> +    else alias;

> the check should be kept otherwise aliases might be added which don't have any effect.

What do you mean by "not have any effect"? Cause atm the check is not stopping anyone from aliasing a package that has never existed. All they do is prevent you from leaving some of the dead code in `node-packages.nix` around
