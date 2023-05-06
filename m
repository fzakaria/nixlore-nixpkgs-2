From: "ehllie" <ehllie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages: add aliases
Date: Sat, 06 May 2023 12:11:30 +0000
Message-ID: <229639.rc1186688465@nixpkgs.nixlore.dev>
In-Reply-To: <229639.rc1186458746@nixpkgs.nixlore.dev>
References: <229639@nixpkgs.nixlore.dev> <229639.rc1186458746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229639#discussion_r1186688465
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

I've actually realised it's pretty simple to remove the package from `node-packages.nix`. I just never bothered to actually inspect the contents of the files `node2nix` generates all that much, and assumed it would be more complicated. But a script to do that automatically, or a quick explanation on how to do it would be nice nonetheless.
