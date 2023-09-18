From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outputcheck: init at 0.4.2
Date: Mon, 18 Sep 2023 06:30:33 +0000
Message-ID: <255738.rc1328289620@nixpkgs.nixlore.dev>
In-Reply-To: <255738.patch.44f22143b7cb@nixpkgs.nixlore.dev>
References: <255738@nixpkgs.nixlore.dev> <255738.patch.44f22143b7cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255738#discussion_r1328289620
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ou/outputcheck/package.nix b/pkgs/by-name/ou/outputcheck/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    hash = "sha256-QAlX+dmDKawnEzxtn9TToEmsA9jjzwO04l4bLM3fR/g=";
> +  };
> +
> +  # Fix deprecated 'U' mode in python 3.11
> +  # https://github.com/python/cpython/blob/3.11/Doc/library/functions.rst?plain=1#L1386
> +  postPatch = ''
> +    substituteInPlace OutputCheck/Driver.py \
> +      --replace "argparse.FileType('rU')" "argparse.FileType('r')"

I'm not sure if upstream will respond, but how about submitting an issue or PR?
