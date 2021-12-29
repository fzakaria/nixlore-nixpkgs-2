From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/*: split docs build
Date: Wed, 29 Dec 2021 18:28:52 +0000
Message-ID: <149532.rc776447896@nixpkgs.nixlore.dev>
In-Reply-To: <149532.patch.50954ad1c584@nixpkgs.nixlore.dev>
References: <149532@nixpkgs.nixlore.dev> <149532.patch.50954ad1c584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149532#discussion_r776447896
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/mergeJSON.py b/nixos/lib/make-options-doc/mergeJSON.py
> @@ -0,0 +1,86 @@
> [...]
> +                opt.name,
> +                result[opt.name]['loc'],
> +                opt.value['loc'],
> +            )
> +        result[opt.name] = opt.value
> +    return result
> +
> +warningsAreErrors = sys.argv[1] == "-Werror"

As funny as this is, I think I'd prefer to see `--treat-warnings-as-errors` or `--warnings-are-errors` or something similarly verbose. I don't think this will be used much (if at all) outside of the related tooling here, so I think it's a good idea to be verbose enough that anyone could understand what it's doing without having experience with compiler flags.
