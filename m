From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/system-path: convert environment.systemPackages to an attrset
Date: Wed, 20 Sep 2023 12:06:08 +0000
Message-ID: <255086.rc1331530023@nixpkgs.nixlore.dev>
In-Reply-To: <255086.rc1331485678@nixpkgs.nixlore.dev>
References: <255086@nixpkgs.nixlore.dev> <255086.rc1331485678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255086#discussion_r1331530023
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

Hmm that's a good point. I think we can compare on the `outPath` then?

The issue that we're trying to avoid here is that the same package can be added multiple times with the list syntax, and we don't want to get an error from the module system in that case when they are exactly the same, in that case we can just deduplicate and continue.
