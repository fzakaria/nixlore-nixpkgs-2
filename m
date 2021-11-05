From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] stdenv: add sparc64 cross-compilation support
Date: Fri, 05 Nov 2021 11:13:57 +0000
Message-ID: <141451.rc743573173@nixpkgs.nixlore.dev>
In-Reply-To: <141451.rc727719432@nixpkgs.nixlore.dev>
References: <141451@nixpkgs.nixlore.dev> <141451.rc727719432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141451#discussion_r743573173
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -11,7 +11,7 @@
>  
>        lib = import ./lib;
>  
> -      systems = lib.systems.supported.hydra;
> +      systems = lib.platforms.all;

I'm 90% sure that this should not be changed. `systems` is like the `system` field of derivations (= the `system`/`localSystem` argument to nixpkgs) meaning the platform the derivation is *built on*. Consequently `lib.systems.supported.hydra` is Tier 3 and above, meaning all platforms for which a native `stdenv` is available.

For a jobset `system` can't be `sparc64-linux` atm anyways, as a native `stdenv` is not available, but rather `pkgsCross` needs to be used or `crossSystem` passed (which is not possible with flakes however as far as I know).
