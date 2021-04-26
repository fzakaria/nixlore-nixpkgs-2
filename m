From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: provide a deterministically built gcc
Date: Mon, 26 Apr 2021 18:58:09 +0000
Message-ID: <112928.rc620567454@nixpkgs.nixlore.dev>
In-Reply-To: <112928.rc620278384@nixpkgs.nixlore.dev>
References: <112928@nixpkgs.nixlore.dev> <112928.rc620278384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112928#discussion_r620567454
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9814,6 +9821,8 @@ in
>    gcc9Stdenv = overrideCC gccStdenv buildPackages.gcc9;
>    gcc10Stdenv = overrideCC gccStdenv buildPackages.gcc10;
>  
> +  fastStdenv = overrideCC gccStdenv (wrapNonDeterministicGcc gccStdenv buildPackages.gcc10);

I made it more discoverable and documented it [here](https://github.com/NixOS/nixpkgs/pull/120775) and [here](https://nixos.wiki/wiki/C#Faster_GCC_compiler)
