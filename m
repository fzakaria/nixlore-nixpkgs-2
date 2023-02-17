From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docs: Building a stdenv package in nix-shell
Date: Fri, 17 Feb 2023 15:40:15 +0000
Message-ID: <216650.rc1109993391@nixpkgs.nixlore.dev>
In-Reply-To: <216650.patch.a44f389aaef1@nixpkgs.nixlore.dev>
References: <216650@nixpkgs.nixlore.dev> <216650.patch.a44f389aaef1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216650#discussion_r1109993391
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -95,6 +95,27 @@ installPhase() {
> [...]
> +To build a `stdenv` package in a [`nix-shell`](https://nixos.org/manual/nix/unstable/command-ref/nix-shell.html), use
> +
> +```bash
> +nix-shell '<nixpkgs>' -A some_package
> +eval ${unpackPhase:-unpackPhase}
> +cd $sourceRoot
> +eval ${patchPhase:-patchPhase}
> +eval ${configurePhase:-configurePhase}

this fails for cmake builds where we need `cmakeConfigurePhase`

ideally this should be generic, ie something like `for phase in $phases; do eval $phase; done`
