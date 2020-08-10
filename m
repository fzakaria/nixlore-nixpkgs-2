From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agdaPackages.generic: init at v0.1
Date: Mon, 10 Aug 2020 14:21:39 +0000
Message-ID: <95059.rc467938124@nixpkgs.nixlore.dev>
In-Reply-To: <95059.rc467935202@nixpkgs.nixlore.dev>
References: <95059@nixpkgs.nixlore.dev> <95059.rc467935202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95059#discussion_r467938124
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/generic/default.nix b/pkgs/development/libraries/agda/generic/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    sha256 = "121121rg3daaqp91845fbyws6g28hyj1ywmh12n54r3nicb35g5q";
> +  };
> +
> +  buildInputs = [
> +    standard-library
> +  ];
> +
> +  preBuild = ''

I agree but maybe this should a different PR. A potential problem with this is that you need a way to get where the source lives. This is given as the `include` field in the `.agda-lib` file but we don't currently extract it. This file could also contain multiple include sources
