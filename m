From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curlie: fix build on darwin
Date: Wed, 28 Sep 2022 17:53:26 +0000
Message-ID: <193368.rc982705306@nixpkgs.nixlore.dev>
In-Reply-To: <193368.patch.091016de0b63@nixpkgs.nixlore.dev>
References: <193368@nixpkgs.nixlore.dev> <193368.patch.091016de0b63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193368#discussion_r982705306
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curlie/default.nix b/pkgs/tools/networking/curlie/default.nix
> @@ -8,10 +8,14 @@ buildGoModule rec {
> [...]
>      repo = pname;
>      rev = "v${version}";
> -    hash = "sha256-3EKxuEpFm+lp2myMfymYYY9boSXGOF2iAdjtGKnjJK0=";
> +    hash = "sha256-9p/1tHcTBasMx8/vzQNgwZVsPrQ4f1apf3ZzMVHqGxs=";
> +    postFetch = ''
> +      cd $out
> +      patch -p1 < ${./bump-golang-x-sys.patch}
> +    '';

Why are we not using patches?
