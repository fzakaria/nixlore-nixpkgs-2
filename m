From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.customisation: add uncurried form of makeScopeWithSplicing
Date: Mon, 21 Aug 2023 14:16:09 +0000
Message-ID: <245957.rc1300175941@nixpkgs.nixlore.dev>
In-Reply-To: <245957.patch.a1fdbae706c8@nixpkgs.nixlore.dev>
References: <245957@nixpkgs.nixlore.dev> <245957.patch.a1fdbae706c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245957#discussion_r1300175941
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -277,9 +277,24 @@ rec {
> [...]
> +  /* backward compatibility with old uncurried form; deprecated */
> +  makeScopeWithSplicing =
> +    splicePackages: newScope: otherSplices: keep: extra: f:
> +    makeScopeWithSplicing' {
> +      inherit splicePackages newScope otherSplices keep extra f;
> +    };
> +
>    /* Like the above, but aims to support cross compilation. It's still ugly, but

Also, this comment is a bit confusing now; it should probably explicitly say "Like makeScope...".
