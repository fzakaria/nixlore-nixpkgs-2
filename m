From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.torch: Fix performance problem on darwin
Date: Fri, 10 Mar 2023 02:18:28 +0000
Message-ID: <220017.rc1131882434@nixpkgs.nixlore.dev>
In-Reply-To: <220017.rc1131629931@nixpkgs.nixlore.dev>
References: <220017@nixpkgs.nixlore.dev> <220017.rc1131629931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220017#discussion_r1131882434
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -9,14 +9,18 @@
> [...]
>    numpy, pyyaml, cffi, click, typing-extensions,
>  
>    # Unit tests
>    hypothesis, psutil,
>  
> +  # Disable MKLDNN on aarch64-darwin, it negatively impacts performance,
> +  # this is also what official pytorch build does
> +  mklDnnSupport ? !(stdenv.isDarwin && stdenv.isAarch64),

Silly me
