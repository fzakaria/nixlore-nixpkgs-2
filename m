From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] evcxr.withPackages for Rust package environments
Date: Thu, 13 Jul 2023 19:35:57 +0000
Message-ID: <236407.rc1262981648@nixpkgs.nixlore.dev>
In-Reply-To: <236407.patch.ed657bff50fe@nixpkgs.nixlore.dev>
References: <236407@nixpkgs.nixlore.dev> <236407.patch.ed657bff50fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236407#discussion_r1262981648
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/evcxr/withPackages.nix b/pkgs/development/interpreters/evcxr/withPackages.nix
> @@ -0,0 +1,109 @@
> [...]
> +
> +    # Set up fake index
> +    mkdir -p index_base
> +    ln -s ${cratesIndex} index_base/index
> +
> +    # Set up HOME with cargo config
> +    mkdir -p home/.cargo
> +    export HOME=$(pwd)/home

Nit: Perhaps we should add quotes around the RHS.
