From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clightning: add darwin support
Date: Tue, 01 Mar 2022 17:32:03 +0000
Message-ID: <162395.rc816993105@nixpkgs.nixlore.dev>
In-Reply-To: <162395.rc816986473@nixpkgs.nixlore.dev>
References: <162395@nixpkgs.nixlore.dev> <162395.rc816986473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162395#discussion_r816993105
X-GitHub-Login: siraben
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

I suggest patching the package files to replace occurrences of `gsed` with `sed`.
