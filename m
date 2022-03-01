From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clightning: add darwin support
Date: Tue, 01 Mar 2022 17:24:04 +0000
Message-ID: <162395.rc816986473@nixpkgs.nixlore.dev>
In-Reply-To: <162395.patch.d39c8a2bf69a@nixpkgs.nixlore.dev>
References: <162395@nixpkgs.nixlore.dev> <162395.patch.d39c8a2bf69a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162395#discussion_r816986473
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/clightning/default.nix b/pkgs/applications/blockchains/clightning/default.nix
> @@ -1,23 +1,15 @@
> [...]
> +{ pkgs }:
>  let
> -  py3 = python3.withPackages (p: [ p.Mako p.mrkd ]);
> -in
> +  py3 = pkgs.python38.withPackages (p: with p; [ Mako mrkd ]);
> + 
> +  # when building on darwin we somehow have to tell make where to find gsed
> +  gsed = with pkgs; if stdenv.isDarwin then pkgs.gnused.overrideDerivation( attrs: {

We should be patching usages of sed instead of overriding the derivation here. I see that you replaced the import list with `pkgs` so that you could do this, but I think this is pretty bad practice in nixpkgs.
