From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/linux/default.nix: add gcc rebuild during bootstrap
Date: Sat, 07 Jan 2023 00:08:51 +0000
Message-ID: <209063.rc1063896316@nixpkgs.nixlore.dev>
In-Reply-To: <209063.rc1062968882@nixpkgs.nixlore.dev>
References: <209063@nixpkgs.nixlore.dev> <209063.rc1062968882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209063#discussion_r1063896316
X-GitHub-Login: ghost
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

> I don't quite understand the reason for building static libraries in the first place

Yeah I know; it took me a long time to understand it.

I really appreciate the work you did in #208478 to document some of this stuff, but I feel like this PR is very very rushed, without a full understanding of the effects it will have.

> I would like to clean it up separately (probably outside this PR, as it's already quite big)

What's the big hurry?
