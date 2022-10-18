From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc11: Update back to 11.3 on Darwin
Date: Tue, 18 Oct 2022 17:14:48 +0000
Message-ID: <196565.rc998507981@nixpkgs.nixlore.dev>
In-Reply-To: <196565.patch.ddb5ea3e6989@nixpkgs.nixlore.dev>
References: <196565@nixpkgs.nixlore.dev> <196565.patch.ddb5ea3e6989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196565#discussion_r998507981
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/11/default.nix b/pkgs/development/compilers/gcc/11/default.nix
> @@ -70,10 +64,14 @@ let majorVersion = "11";
> [...]
> -      })
> +      ++ optionals stdenv.isDarwin [
> +        (fetchpatch {
> +          # Corresponds to https://github.com/iains/gcc-11-branch/releases/tag/gcc-11.3-darwin-r2
> +          url = "https://github.com/Homebrew/formula-patches/raw/8184603db1db7da12d0fbfa47e1329ba0e21558e/gcc/gcc-11.3.0-arm.diff";
> +          sha256 = "sha256-sEClJ7BzXJccLm+V6LF9Ioe4o/aV3iJ4akvOVoPG5pA=";
> +        })
> +        ./libgcc-darwin-libemutls-no-shared.patch

If you've submitted this upstream, please include a link
