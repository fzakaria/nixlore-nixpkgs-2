From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/system-path: convert environment.systemPackages to an attrset
Date: Wed, 20 Sep 2023 12:43:51 +0000
Message-ID: <255086.rc1331574045@nixpkgs.nixlore.dev>
In-Reply-To: <255086.rc1331485678@nixpkgs.nixlore.dev>
References: <255086@nixpkgs.nixlore.dev> <255086.rc1331485678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255086#discussion_r1331574045
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -469,7 +469,7 @@ rec {
>        descriptionClass = "noun";
>        check = x: isDerivation x || isStorePath x;
>        merge = loc: defs:
> -        let res = mergeOneOption loc defs;
> +        let res = mergeEqualOption loc defs;

> That would mean that things like passthru are not taken into account in the deduplication though.

This could be a problem: I know several packages that provide plugins this way and you may want to override the package to add your own plugin, for example.
