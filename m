From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.cctools: use clang for as on aarch64-darwin
Date: Wed, 17 Mar 2021 03:01:43 +0000
Message-ID: <115167.rc595678690@nixpkgs.nixlore.dev>
In-Reply-To: <115167.rc595649302@nixpkgs.nixlore.dev>
References: <115167@nixpkgs.nixlore.dev> <115167.rc595649302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115167#discussion_r595678690
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/binutils/default.nix b/pkgs/os-specific/darwin/binutils/default.nix
> @@ -49,7 +48,20 @@ stdenv.mkDerivation {
> [...]
>      done
> -  '';
> +  ''
> +  + (if stdenv.isAarch64 then ''
> +    # On aarch64-darwin we must use clang, because "as" from cctools just doesn't
> +    # handle the arch. Proxying calls via cctools to a wrapped clang produces
> +    # quite a bit of warnings, so we're skipping the intermediary here.
> +    makeWrapper "${clang-unwrapped}/bin/clang" "$out/bin/as" \

Oh, this way there's no change for `x86_64-darwin` at all, I like it. Amended.

I also extracted the comment outside of the shell command to avoid rebuilds after comment change.
