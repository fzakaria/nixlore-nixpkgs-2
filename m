From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/system-path: convert environment.systemPackages to an attrset
Date: Wed, 20 Sep 2023 13:08:25 +0000
Message-ID: <255086.rc1331606634@nixpkgs.nixlore.dev>
In-Reply-To: <255086.rc1331485678@nixpkgs.nixlore.dev>
References: <255086@nixpkgs.nixlore.dev> <255086.rc1331485678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255086#discussion_r1331606634
X-GitHub-Login: roberth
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

I don't think it's necessary for this change to be part of this PR.

Final thought: probably an appropriate equality for packages depends on the use case, so we might want to do this not in `types.nix`, but rather make exceptions where in concrete cases where we can reason about which definitions are equivalent given how the option is used.
