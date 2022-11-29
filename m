From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmdstan: unbreak on aarch64-linux
Date: Tue, 29 Nov 2022 16:23:44 +0000
Message-ID: <203381.rc1034976030@nixpkgs.nixlore.dev>
In-Reply-To: <203381.patch.79a7bab63067@nixpkgs.nixlore.dev>
References: <203381@nixpkgs.nixlore.dev> <203381.patch.79a7bab63067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203381#discussion_r1034976030
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cmdstan/default.nix b/pkgs/development/compilers/cmdstan/default.nix
> @@ -1,14 +1,25 @@
> [...]
> +      url = "https://github.com/stan-dev/cmdstan/releases/download/v${version}/cmdstan-${version}-linux-arm64.tar.gz";
> +      sha256 = "sha256-oj/7JHT4LZcRAHiA2KbM6pZbOe6C98Ff//cNsG9DIm8=";
> +    };
> +    x86_64-darwin = fetchurl {
> +      url = "https://github.com/stan-dev/cmdstan/releases/download/v${version}/cmdstan-${version}.tar.gz";
> +      sha256 = "sha256-BMqRRWIC/Z7It2qkESJd9L3ycyxvA6NHiWbAvzVMzIQ=";
> +    };
> +    x86_64-linux = x86_64-darwin;

Shouldn't we then differentiate between arch instead?
