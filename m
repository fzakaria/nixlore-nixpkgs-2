From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.customisation: add uncurried form of makeScopeWithSplicing
Date: Mon, 21 Aug 2023 16:58:30 +0000
Message-ID: <245957.rc1300402296@nixpkgs.nixlore.dev>
In-Reply-To: <245957.rc1300172543@nixpkgs.nixlore.dev>
References: <245957@nixpkgs.nixlore.dev> <245957.rc1300172543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245957#discussion_r1300402296
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -277,9 +277,24 @@ rec {
>          };
>      in self;
>  
> +  /* backward compatibility with old uncurried form; deprecated */
> +  makeScopeWithSplicing =
> +    splicePackages: newScope: otherSplices: keep: extra: f:
> +    makeScopeWithSplicing' {
> +      inherit splicePackages newScope otherSplices keep extra f;

https://github.com/NixOS/nixpkgs/pull/250575
