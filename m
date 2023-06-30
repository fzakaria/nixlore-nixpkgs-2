From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: Darwin stdenv rework
Date: Fri, 30 Jun 2023 18:13:04 +0000
Message-ID: <240433.rc1248151449@nixpkgs.nixlore.dev>
In-Reply-To: <240433.patch.ebc1bcf409aa@nixpkgs.nixlore.dev>
References: <240433@nixpkgs.nixlore.dev> <240433.patch.ebc1bcf409aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240433#discussion_r1248151449
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -314,495 +368,1016 @@ rec {
> [...]
> +  #  - sigtool is too old and does not accept the `--sign` argument;
> +  #  - sigtool is new enough to accept the `--sign` argument, but it aborts when it is invoked on a
> +  #    binary that is already signed; or
> +  #  - compiler-rt attempts to invoke `codesign` on x86_64-darwin, but `sigtool` is not currently
> +  #    part of the x86_64-darwin bootstrap tools.
> +  #
> +  # This stage also builds CF and Libsystem to simplify assertions and assumptions for later by
> +  # making sure both packages are present on x86_64-darwin and aarch64-darwin.

I appreciate the context from this detailed comment, which is the only reason I can ask these follow up questions:

1. Does this mean we can remove a rebuild of the linker if bootstrap tools can be updated one day to use a recent enough linker (or is the recency check a moving target so we should always keep this here)?

2. It's not obvious to me how CF and Libsystem are being built in this stage (I guess it's because I don't see any obvious references to either in the code).
