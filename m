From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] circt: 1.45.0 -> 1.48.0 with version info fix
Date: Tue, 01 Aug 2023 06:09:47 +0000
Message-ID: <246499.rc1280148384@nixpkgs.nixlore.dev>
In-Reply-To: <246499.rc1280135770@nixpkgs.nixlore.dev>
References: <246499@nixpkgs.nixlore.dev> <246499.rc1280135770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246499#discussion_r1280148384
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/circt/default.nix b/pkgs/development/compilers/circt/default.nix
> @@ -6,22 +6,30 @@
> [...]
>    };
>  
> +  patches = [
> +    # circt uses git to check its version,
> +    # but when cloned on nix it can't access git.
> +    # So this patch hard codes the version.
> +    (substituteAll { src = ./circt-version.diff; version = src.rev; })
> +  ];

Thanks for the suggestion!
Yes, I think this would work too.
