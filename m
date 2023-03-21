From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fontconfig: 2.14.0 -> 2.14.2
Date: Tue, 21 Mar 2023 12:31:09 +0000
Message-ID: <222229.rc1143303444@nixpkgs.nixlore.dev>
In-Reply-To: <222229.rc1143152367@nixpkgs.nixlore.dev>
References: <222229@nixpkgs.nixlore.dev> <222229.rc1143152367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222229#discussion_r1143303444
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/fonts/fontconfig.nix b/nixos/modules/config/fonts/fontconfig.nix
> @@ -67,12 +67,6 @@ let
> [...]
> -        <edit mode="append" name="antialias">
> -          ${fcBool cfg.antialias}
> -        </edit>
> -        <edit mode="append" name="rgba">
> -          <const>${cfg.subpixel.rgba}</const>
> -        </edit>
>          <edit mode="append" name="lcdfilter">
>            <const>lcd${cfg.subpixel.lcdfilter}</const>

Actually. We will have the worst of both worlds here, as we would need to create a substring for `stateVersion` <= 23.05 anyway
