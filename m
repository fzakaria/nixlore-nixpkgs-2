From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: 0.4.4 -> 0.5.0
Date: Tue, 26 Jan 2021 16:57:59 +0000
Message-ID: <110837.rc564673401@nixpkgs.nixlore.dev>
In-Reply-To: <110837.patch.68a780e669e8@nixpkgs.nixlore.dev>
References: <110837@nixpkgs.nixlore.dev> <110837.patch.68a780e669e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110837#discussion_r564673401
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25292,8 +25292,16 @@ in
>        luajit;
>    };
>  
> +  neovim-nightly-unwrapped = callPackage ../applications/editors/neovim/nightly.nix {
> +    lua =
> +      # neovim doesn't work with luajit on aarch64: https://github.com/neovim/neovim/issues/7879
> +      if stdenv.isAarch64 then lua5_1 else
> +      luajit;

This bug doesn't seem to apply anymore (it was closed quite long time ago).
