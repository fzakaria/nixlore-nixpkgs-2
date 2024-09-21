From: "sachinchaudhary1808" <sachinchaudhary1808@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: espanso-wayland: service start failure
Date: Sat, 21 Sep 2024 05:32:50 +0000
Message-ID: <249364.c2365010520@nixpkgs.nixlore.dev>
In-Reply-To: <249364@nixpkgs.nixlore.dev>
References: <249364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249364#issuecomment-2365010520
X-GitHub-Login: sachinchaudhary1808
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > why do i get attribute wayland missing this config ?
> > ```
> >   services.espanso = {
> >     enable = true;
> >     package = pkgs.espanso-wayland;
> >   };
> > ```
> 
> Are you on NixOS 24.05? If so, then it is because the `services.espanso.wayland` option got removed but a [check for it remained](https://github.com/NixOS/nixpkgs/blob/dbebdd67a6006bb145d98c8debf9140ac7e651d0/nixos/modules/services/desktops/espanso.nix#L18). That is fixed in unstable by PR #316519. (Interestingly, in unstable the `services.espanso.wayland` option is back but not used anymore, because of a [minor race condition](https://github.com/NixOS/nixpkgs/pull/317457#issuecomment-2230935531); it will be removed for good in an upcoming commit).

okay
