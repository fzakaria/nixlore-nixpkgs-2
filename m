From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages: add aliases
Date: Fri, 05 May 2023 20:19:39 +0000
Message-ID: <229639.rc1186471170@nixpkgs.nixlore.dev>
In-Reply-To: <229639.rc1186458746@nixpkgs.nixlore.dev>
References: <229639@nixpkgs.nixlore.dev> <229639.rc1186458746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229639#discussion_r1186471170
X-GitHub-Login: lilyinstarlight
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

That makes sense. I'd originally figured people could just remove the individual entry in node-packages.nix by hand, but it is a large unwieldy file and alternative to manual editing, letting that script run for hours is hell

Maybe I could make a quick script to remove singular attrs from node-packages.nix?

Otherwise yeah I guess I'll do the json check or remove the check
