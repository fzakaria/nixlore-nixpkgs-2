From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/linux/default.nix: add gcc rebuild during bootstrap
Date: Fri, 06 Jan 2023 04:48:17 +0000
Message-ID: <209063.rc1063095582@nixpkgs.nixlore.dev>
In-Reply-To: <209063.rc1062968882@nixpkgs.nixlore.dev>
References: <209063@nixpkgs.nixlore.dev> <209063.rc1062968882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209063#discussion_r1063095582
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -284,21 +282,63 @@ in
> [...]
> +        mpfr = makeStaticLibrariesAndMark super.mpfr;
> +        libmpc = makeStaticLibrariesAndMark super.libmpc;
> +        isl = makeStaticLibrariesAndMark super.isl_0_20;
> +        # Use a deterministically built compiler
> +        # see https://github.com/NixOS/nixpkgs/issues/108475 for context
> +        reproducibleBuild = true;
> +        profiledCompiler = false;
> +      };

I don't quite understand the reason for building static libraries in the first place, thus cargo-culted it as is in both places. My vague understanding is that we do it to not confuse `nixpkgs` variants of the libraries with `bootstrapTools` variants of the same libraries.

I would like to clean it up separately (probably outside this PR, as it's already quite big) and remove the need for static builds entirely. I think we can do it in a similar fashion we sorted `libstdc++.so` clash in this PR: remove unversioned .so files completely and possibly move out versioned `.so` or `.a` files to a private directory. But I need to make sure those libraries are not used for linking anywhere before gcc.
