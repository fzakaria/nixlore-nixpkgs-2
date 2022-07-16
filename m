From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcppt: 3.5.0 -> 4.2.1
Date: Sat, 16 Jul 2022 12:41:10 +0000
Message-ID: <179711.rc922676206@nixpkgs.nixlore.dev>
In-Reply-To: <179711.rc922672131@nixpkgs.nixlore.dev>
References: <179711@nixpkgs.nixlore.dev> <179711.rc922672131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179711#discussion_r922676206
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6019,7 +6019,9 @@ with pkgs;
>  
>    fcitx5-table-other = callPackage ../tools/inputmethods/fcitx5/fcitx5-table-other.nix { };
>  
> -  fcppt = callPackage ../development/libraries/fcppt { };
> +  fcppt = callPackage ../development/libraries/fcppt {
> +    stdenv = if stdenv.targetPlatform.isAarch64 then gcc10Stdenv else stdenv;

You are absolutely correct, I just wanted to see if I could actually get it to compile this way. But it's not a good solution indeed, so I reverted the change.
