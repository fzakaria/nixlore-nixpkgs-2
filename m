From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages: add aliases
Date: Sat, 06 May 2023 12:07:55 +0000
Message-ID: <229639.rc1186688040@nixpkgs.nixlore.dev>
In-Reply-To: <229639.rc1186458746@nixpkgs.nixlore.dev>
References: <229639@nixpkgs.nixlore.dev> <229639.rc1186458746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229639#discussion_r1186688040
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

Is a short script to remove entries from both `node-packages.nix` and `node-packages.json` sufficient for you @ehllie?

I made a very hacky one last night and can open a PR with the script and instructions to use it in the comment in `aliases.nix`
