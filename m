From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/dolphin: init
Date: Mon, 18 Sep 2023 17:40:59 +0000
Message-ID: <255675.rc1329080279@nixpkgs.nixlore.dev>
In-Reply-To: <255675.patch.16b907f242b5@nixpkgs.nixlore.dev>
References: <255675@nixpkgs.nixlore.dev> <255675.patch.16b907f242b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255675#discussion_r1329080279
X-GitHub-Login: lf-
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

This seems aggressive and should at minimum be a `mkDefault`, but I think it is just the wrong way to do things. I am not sure the correct way, but it probably involves a config file on your specific machine.
