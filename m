From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotify: 2.0.21 -> 2.1.0
Date: Fri, 01 Oct 2021 16:42:30 +0000
Message-ID: <140139.rc720393693@nixpkgs.nixlore.dev>
In-Reply-To: <140139.rc720356013@nixpkgs.nixlore.dev>
References: <140139@nixpkgs.nixlore.dev> <140139.rc720356013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140139#discussion_r720393693
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gotify/ui.nix b/pkgs/servers/gotify/ui.nix
> @@ -10,16 +10,52 @@ yarn2nix-moretea.mkYarnPackage rec {
> [...]
> +      rev = "v${version}";
> +      sha256 = import ./source-sha.nix;
> +    };
> +    postPatch = ''
> +      substituteInPlace ui/yarn.lock \
> +        --replace \
> +          "https://registry.npmjs.org/caniuse-lite/-/caniuse-lite-1.0.30001237.tgz" \
> +          "https___registry.npmjs.org_caniuse_lite___caniuse_lite_1.0.30001237.tgz"

I think that yarn wrongly recognizes it as some kind of external dependency, so we override it with the `___`-style that's used for the artificial offline cache.

However I don't think that yarn really cares about people trying to re-implement this somehow.
