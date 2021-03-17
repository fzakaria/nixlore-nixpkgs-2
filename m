From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.cctools: use clang for as on aarch64-darwin
Date: Wed, 17 Mar 2021 01:27:49 +0000
Message-ID: <115167.rc595649302@nixpkgs.nixlore.dev>
In-Reply-To: <115167.patch.b25ee941875f@nixpkgs.nixlore.dev>
References: <115167@nixpkgs.nixlore.dev> <115167.patch.b25ee941875f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115167#discussion_r595649302
X-GitHub-Login: veprbl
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

```suggestion
    rm "$out/bin/as"
    makeWrapper "${clang-unwrapped}/bin/clang" "$out/bin/as" \
```
And get rid of changes on x86_64-darwin?
