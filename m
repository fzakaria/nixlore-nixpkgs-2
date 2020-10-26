From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] undervolt: expose power limits as Nixopts
Date: Mon, 26 Oct 2020 21:32:09 +0000
Message-ID: <95011.rc512281536@nixpkgs.nixlore.dev>
In-Reply-To: <95011.rc509632117@nixpkgs.nixlore.dev>
References: <95011@nixpkgs.nixlore.dev> <95011.rc509632117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95011#discussion_r512281536
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/undervolt.nix b/nixos/modules/services/hardware/undervolt.nix
> @@ -21,6 +26,9 @@ let
>  
>      temp-bat = cfg.tempBat;
>      temp-ac = cfg.tempAc;
> +
> +    power-limit-long = mkPLimit cfg.p1.limit cfg.p1.window;
> +    power-limit-short = mkPLimit cfg.p2.limit cfg.p2.window;

I agree that we should use the original name of the option. Its not our place to rename it, it only adds to the confusion. If you mention the term "P1" and "P2" in the relevant descriptions, searchability should be just as good.

If feel strongly that the names should be kept p1 and p2, the description should at least mention the name of the underlying configuration options.
