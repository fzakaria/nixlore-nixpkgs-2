From: "felixalbrigtsen" <felixalbrigtsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thc-hydra: patch to build on darwin
Date: Mon, 18 Sep 2023 21:53:52 +0000
Message-ID: <255565.rc1329320965@nixpkgs.nixlore.dev>
In-Reply-To: <255565.rc1328653482@nixpkgs.nixlore.dev>
References: <255565@nixpkgs.nixlore.dev> <255565.rc1328653482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255565#discussion_r1329320965
X-GitHub-Login: felixalbrigtsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/thc-hydra/default.nix b/pkgs/tools/security/thc-hydra/default.nix
> @@ -23,6 +23,8 @@ stdenv.mkDerivation rec {
>        --replace "-lcurses" "-lncurses"
>    '';
>  
> +  makeFlags = lib.optional stdenv.isDarwin "CFLAGS='-Wno-undef-prefix'";

This is exactly what I was looking for, thanks!
