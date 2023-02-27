From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: 2.10.1 -> 2.10.3
Date: Mon, 27 Feb 2023 15:29:20 +0000
Message-ID: <218602.rc1118906795@nixpkgs.nixlore.dev>
In-Reply-To: <218602.rc1118899934@nixpkgs.nixlore.dev>
References: <218602@nixpkgs.nixlore.dev> <218602.rc1118899934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218602#discussion_r1118906795
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
> @@ -25,16 +25,22 @@ let
> [...]
> -    hash = "sha256-omg4WNX/DegN6xjHBBGwEijqtvd/b9VfcCC71KfXq98=";
> +    hash = "sha256-ogwJTsd2xrWp54utcyG1QO7hGxBC6S4hVlmmGESyPBQ=";
>    };
> 
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace "distro>=1.5.0,<1.6.0" "distro>=1.5.0" \
> +      --replace "cryptography>=3.3.2,<38.0.5" "cryptography>=39.0.1"

I doubt this would make a difference. Because `cryptography` is already at a version beyond that. But. Done.
