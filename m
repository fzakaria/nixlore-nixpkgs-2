From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc:8.10.2Binary bootstrap for 8.8 on aarch64 (NixOS#97407)
Date: Wed, 21 Oct 2020 00:47:18 +0000
Message-ID: <101214.rc508924286@nixpkgs.nixlore.dev>
In-Reply-To: <101214.patch.1c2ee215abdf@nixpkgs.nixlore.dev>
References: <101214@nixpkgs.nixlore.dev> <101214.patch.1c2ee215abdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101214#discussion_r508924286
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.2-binary.nix b/pkgs/development/compilers/ghc/8.10.2-binary.nix
> @@ -128,14 +130,33 @@ stdenv.mkDerivation rec {
> [...]
> +
> +      for p in $(find "$out/lib" -type f -executable); do
> +        if isELF "$p"; then
> +          echo "Patchelfing $p"
> +          patchelf --set-rpath "\$ORIGIN:\$ORIGIN/../.." $p
> +        fi
> +      done
> +      ''

Could you add a little more explanation about what is going on here, and why this is needed?

I imagine you want to modify the rpaths as little as possible, so you link the various libraries into a single directory and set the rpaths to that directory.

It would be nice to have a little bit more of an explanation so that someone doesn't come along and remove this section (not understanding that it was necessary).
