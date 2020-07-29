From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cfssl: 1.3.2 -> 1.4.1
Date: Wed, 29 Jul 2020 19:11:16 +0000
Message-ID: <94123.rc462526298@nixpkgs.nixlore.dev>
In-Reply-To: <94123.rc462423529@nixpkgs.nixlore.dev>
References: <94123@nixpkgs.nixlore.dev> <94123.rc462423529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94123#discussion_r462526298
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/go.rice/default.nix b/pkgs/tools/misc/go.rice/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    repo = "go.rice";
> +    rev = "v${version}";
> +    sha256 = "0m1pkqnx9glf3mlx5jdaby9yxccbl02jpjgpi4m7x1hb4s2gn6vx";
> +  };
> +
> +  vendorSha256 = "0cb5phyl2zm1xnkhvisv0lzgknsi93yzmpayg30w7jc6z4icwnw7";
> +
> +  subPackages = [ "." "rice" ];

`find . -type f -name \*$type.go -exec dirname {} \; | grep -v "/vendor/" | sort --unique` would also match: https://github.com/GeertJohan/go.rice/tree/master/example We don't want that built.
