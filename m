From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introducing lib.symbols
Date: Thu, 21 Jul 2022 14:13:59 +0000
Message-ID: <182320.rc926730471@nixpkgs.nixlore.dev>
In-Reply-To: <182320.patch.f6499ba08168@nixpkgs.nixlore.dev>
References: <182320@nixpkgs.nixlore.dev> <182320.patch.f6499ba08168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182320#discussion_r926730471
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
> @@ -129,6 +131,9 @@ let
>  
>      dontFixup = true;
>    }; in modArgs // (
> +    if vendorSha256 == lib.symbols.NOCHROOT then
> +      { __noChroot = true; }

Is `__noChroot` permitted on ofborg and hydra? If so, you may want to add a test for this.

It might be ok to leave this in "unsupported" territory.
