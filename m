From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oil: 0.10.1 -> 0.11.0
Date: Fri, 01 Jul 2022 18:26:47 +0000
Message-ID: <179637.rc912171949@nixpkgs.nixlore.dev>
In-Reply-To: <179637.rc911991717@nixpkgs.nixlore.dev>
References: <179637@nixpkgs.nixlore.dev> <179637.rc911991717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179637#discussion_r912171949
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/oil/default.nix b/pkgs/shells/oil/default.nix
> @@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
>  
>    strictDeps = true;
>    buildInputs = lib.optional withReadline readline;
> -  configureFlags = lib.optional withReadline "--with-readline";
> +  configureFlags = lib.optionals withReadline [ "--with-readline" ];

I've seen a couple people refer to https://discourse.nixos.org/t/lib-optional-considered-harmful/7081 lately, so I assumed there was consensus while there actually isn't.
I can revert if you wish.
