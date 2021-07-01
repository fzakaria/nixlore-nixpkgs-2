From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] haskellPackages: update stackage and hackage
Date: Thu, 01 Jul 2021 00:06:12 +0000
Message-ID: <127833.rc661885638@nixpkgs.nixlore.dev>
In-Reply-To: <127833.rc661883832@nixpkgs.nixlore.dev>
References: <127833@nixpkgs.nixlore.dev> <127833.rc661883832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127833#discussion_r661885638
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/mark-broken.sh b/maintainers/scripts/haskell/mark-broken.sh
> @@ -28,10 +28,11 @@ broken-packages:
>    # These packages don't compile.
>  EOF
>  
> +# clear environment here to avoid things like allowing broken builds in

Ah, from Matrix it looks like this is to make sure that env vars like `NIXPKGS_ALLOW_BROKEN` are not set, which would mess up `maintainers/scripts/haskell/transitive-broken-packages.nix`.
