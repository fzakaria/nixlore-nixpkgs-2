From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Thu, 09 Mar 2023 08:02:12 +0000
Message-ID: <209870.rc1130614895@nixpkgs.nixlore.dev>
In-Reply-To: <209870.patch.7553d0fe2980@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.patch.7553d0fe2980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1130614895
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/libgcc.nix b/pkgs/development/compilers/gcc/common/libgcc.nix
> @@ -0,0 +1,88 @@
> [...]
> +    # move `libgcc_s.so` into its own output, `$libgcc`
> +    + lib.optionalString enableLibGccOutput (''
> +      # move libgcc from lib to its own output (libgcc)
> +      mkdir -p $libgcc/lib
> +      mv    $lib/lib/libgcc_s.so      $libgcc/lib/
> +      mv    $lib/lib/libgcc_s.so.1    $libgcc/lib/
> +      ln -s $libgcc/lib/libgcc_s.so   $lib/lib/
> +      ln -s $libgcc/lib/libgcc_s.so.1 $lib/lib/

In case of `firefox / lld` you noticed that you need to pass some form of a path to `libgcc_s.so` and add `-L${gccForLibs.libgcc}/lib` to the `cc-wrapper`.

Here you effectively make `$libgcc/lib` and `$lib/lib/` interchangeable for that purpose.

From this my understanding is that `$libgcc/lib` is the preferred path we want to use. I suspect it will trigger addition of `RUNPATH` entries to `$libgcc/lib` to every binary. I think this all is fine.

In light of the above do we need these `ln -s` symlinks shorter and longer term? If we remove them today (or later) will more things break or we could just do it?
