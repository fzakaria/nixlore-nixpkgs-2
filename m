From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/dolphin: init
Date: Wed, 20 Sep 2023 17:18:04 +0000
Message-ID: <255675.rc1331957905@nixpkgs.nixlore.dev>
In-Reply-To: <255675.rc1329080279@nixpkgs.nixlore.dev>
References: <255675@nixpkgs.nixlore.dev> <255675.rc1329080279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255675#discussion_r1331957905
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dolphin.nix b/nixos/modules/programs/dolphin.nix
> @@ -0,0 +1,78 @@
> [...]
> +      # This is needed to have Konsole colorscheme files available in Dolphin
> +      pathsToLink = [
> +        "/share/konsole"
> +      ];
> +
> +      # This is needed to select the Breeze theme
> +      variables = {
> +        QT_STYLE_OVERRIDE = "breeze";

I now created a wrapper package to export this variable only for Dolphin. I also created 2 more options in case the user want to use other themes.
