From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introducing lib.symbols
Date: Sun, 07 Aug 2022 12:49:31 +0000
Message-ID: <182320.rc939662824@nixpkgs.nixlore.dev>
In-Reply-To: <182320.rc926730471@nixpkgs.nixlore.dev>
References: <182320@nixpkgs.nixlore.dev> <182320.rc926730471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182320#discussion_r939662824
X-GitHub-Login: zimbatm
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

It depends on the hydra instance configuration. Is there a way to test this at eval time?
