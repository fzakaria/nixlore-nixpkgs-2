From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: COSMIC Desktop Environment
Date: Fri, 27 Jun 2025 04:43:08 +0000
Message-ID: <259641.c3011637230@nixpkgs.nixlore.dev>
In-Reply-To: <259641@nixpkgs.nixlore.dev>
References: <259641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259641#issuecomment-3011637230
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Someone address a solution to this issue "add language settings unavailable" here [lilyinstarlight/nixos-cosmic#566 (comment)](https://github.com/lilyinstarlight/nixos-cosmic/issues/566#issuecomment-3008076200) . I didn't test it yet (not sure how) but I think I better share it here.
> 
> I tried to add this but it doesn't build :
> 
> ```
> nixpkgs.overlays = [ ( final: prev:
>   prev.cosmic-settings.overrideAttrs (oldAttrs: rec {
>     src = prev.fetchFromGitHub {
>       owner = "kajusnau";
>       repo = "cosmic-settings";
>       rev = "locale-rs-patch";
>       hash = "sha256-8VO17z2nd1PGe1rWyAky06HyLRqrV8DZCEvZ1AUICoI=";
>     };
>     cargoDeps = prev.rustPlatform.fetchCargoVendor {
>       inherit src;
>       hash = "sha256-CpBa2NLirHMcSMO0l8mxD+d6JPP6qkbtdYYrUqgWBuE=";
>     };
>   })
> ) ];
> ```
> 
> I get errors.

Since it is an update to a rust library, its best to address this issue in the next release instead of carrying a Cargo.lock file in nixpkgs.
