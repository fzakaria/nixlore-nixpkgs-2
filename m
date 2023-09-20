From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/system-path: convert environment.systemPackages to an attrset
Date: Wed, 20 Sep 2023 12:47:00 +0000
Message-ID: <255086.rc1331578130@nixpkgs.nixlore.dev>
In-Reply-To: <255086.rc1331485678@nixpkgs.nixlore.dev>
References: <255086@nixpkgs.nixlore.dev> <255086.rc1331485678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255086#discussion_r1331578130
X-GitHub-Login: r-vdp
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

But the final package with the plugin added would still have a different `outPath` then, wouldn't it?

The passthru itself is not part of the drv, so it can only provide things at eval time, but it cannot affect the resulting build output.
