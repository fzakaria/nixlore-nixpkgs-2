From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] stdenv: add sparc64 cross-compilation support
Date: Wed, 22 Dec 2021 15:47:17 +0000
Message-ID: <141451.rc773987933@nixpkgs.nixlore.dev>
In-Reply-To: <141451.rc727719432@nixpkgs.nixlore.dev>
References: <141451@nixpkgs.nixlore.dev> <141451.rc727719432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141451#discussion_r773987933
X-GitHub-Login: zimbatm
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

This change doesn't seem necessary given that `sparc64-linux` is only built using `pkgsCross` as @sternenseemann said.

The main thing you want to check is to see if `nix flakes check` keeps working after the change. It might also cause more/slower evaluation to have all the systems available.
