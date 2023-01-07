From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/linux/default.nix: add gcc rebuild during bootstrap
Date: Sat, 07 Jan 2023 09:22:57 +0000
Message-ID: <209063.rc1063980937@nixpkgs.nixlore.dev>
In-Reply-To: <209063.rc1062968882@nixpkgs.nixlore.dev>
References: <209063@nixpkgs.nixlore.dev> <209063.rc1062968882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209063#discussion_r1063980937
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

> I really appreciate the work you did in https://github.com/NixOS/nixpkgs/pull/208478 to document some of this stuff, but I feel like this PR is very very rushed, without a full understanding of the effects it will have.

I'm quite confident in final results this PR produces. I'm not confident changing initial gcc build process WRT libraries presented in `bootstrapTools`. I needs a lot of staring at the library search paths in many packages. This PR does not change that. Thus it's a lot easier to reason about the change. Changing it separately is a lot easier for me than glob everything together in a single PR.

> > I would like to clean it up separately (probably outside this PR, as it's already quite big)
> What's the big hurry?

I am in no hurry. We either do it or not.
