From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hase: init at unstable-2020-10-06
Date: Sat, 11 Mar 2023 20:56:34 +0000
Message-ID: <220664.rc1133146840@nixpkgs.nixlore.dev>
In-Reply-To: <220664.rc1133114402@nixpkgs.nixlore.dev>
References: <220664@nixpkgs.nixlore.dev> <220664.rc1133114402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220664#discussion_r1133146840
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sparrow3d/default.nix b/pkgs/development/libraries/sparrow3d/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +    hash = "sha256-28j5nbTYBrMN8BQ6XrTlO1D8Viw+RiT3MAl99BAbhR4=";
> +  };
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +
> +  propagatedBuildInputs = [

Well, two things:

1. I believe you can use the function `makePkgconfigItem` to generate pkg-config `.pc` files;
2. I don't know how other distros handle things like this. _However_, given that other distros just throw everything in a global namespace, they are not useful to draw a line here.

OK, keep `propagated???`
