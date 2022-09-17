From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] tandoor-recipes: init at 1.4.1
Date: Sat, 17 Sep 2022 20:03:30 +0000
Message-ID: <191532.rc973623026@nixpkgs.nixlore.dev>
In-Reply-To: <191532.rc973612522@nixpkgs.nixlore.dev>
References: <191532@nixpkgs.nixlore.dev> <191532.rc973612522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191532#discussion_r973623026
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tandoor-recipes/common.nix b/pkgs/applications/misc/tandoor-recipes/common.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "TandoorRecipes";
> +    repo = "recipes";
> +    rev = version;
> +    sha256 = srcSha256;
> +  };
> +

using `rev = version` requires the set to be `rec` or using new function argument.

Not sure what to prefer, though introducing a `let` just to "groups" things is not really something we do often.

Also when looking at a derivation, I hate when I do have to search for the hashes *somewhere* rather than directly under the key.

So I totally second Sandros request
