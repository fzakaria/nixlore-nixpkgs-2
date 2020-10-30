From: "AluisioASG" <AluisioASG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] iosevka: 3.2.2 -> 3.7.1
Date: Fri, 30 Oct 2020 23:18:36 +0000
Message-ID: <99004.rc515420629@nixpkgs.nixlore.dev>
In-Reply-To: <99004.rc515415270@nixpkgs.nixlore.dev>
References: <99004@nixpkgs.nixlore.dev> <99004.rc515415270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99004#discussion_r515420629
X-GitHub-Login: AluisioASG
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

According to [the PR that inits it](https://github.com/NixOS/nixpkgs/pull/32106) and [one of the comments it points to](https://github.com/NixOS/nixpkgs/pull/31835#issuecomment-347048242), one of Iosevka's dependencies (otfcc) didn't build on aarch64 back then. However, I no longer see otfcc in the dependencies list (possibly replaced with [ot-builder](https://github.com/ot-builder/monorepo)), so it'd be worth checking if it works now, [which it seems like it does?](https://github.com/NixOS/nixpkgs/pull/99004/checks?check_run_id=1333017601)
