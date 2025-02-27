From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/dolphin: init
Date: Thu, 27 Feb 2025 16:15:38 +0000
Message-ID: <255675.rc1973914491@nixpkgs.nixlore.dev>
In-Reply-To: <255675.patch.16b907f242b5@nixpkgs.nixlore.dev>
References: <255675@nixpkgs.nixlore.dev> <255675.patch.16b907f242b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255675#discussion_r1973914491
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dolphin.nix b/nixos/modules/programs/dolphin.nix
> @@ -0,0 +1,115 @@
> [...]
> +
> +    nativeBuildInputs = (previousAttrs.nativeBuildInputs or [ ]) ++ [
> +      pkgs.makeBinaryWrapper
> +    ];
> +
> +    # This is needed to select the custom theme
> +    postInstall = ''
> +      wrapProgram $out/bin/dolphin --set-default QT_STYLE_OVERRIDE "${cfg.style}"

This is causing double wrapping
