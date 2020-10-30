From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] iosevka: 3.2.2 -> 3.7.1
Date: Fri, 30 Oct 2020 22:54:04 +0000
Message-ID: <99004.rc515415270@nixpkgs.nixlore.dev>
In-Reply-To: <99004.patch.e237f23b6afc@nixpkgs.nixlore.dev>
References: <99004@nixpkgs.nixlore.dev> <99004.patch.e237f23b6afc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99004#discussion_r515415270
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/iosevka/bin.nix b/pkgs/data/fonts/iosevka/bin.nix
> @@ -1,28 +1,39 @@
> -{ stdenv, fetchzip }:
> -
> +{ stdenv, fetchzip, genericUpdater, common-updater-scripts }:
>  let
> -  version = "3.4.6";
> -in fetchzip {
> -  name = "iosevka-bin-${version}";
> +  pname = "iosevka-bin";

What is the purpose of this package, and what does it provide that `iosevka` doesn't? Overall, I'm asking because I'd like to push this towards a minimal PR that only puts `iosevka` into `node-packages.json` to allow @cideM grab it to his next round of `./generate.sh`.
