From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] farge: fix dependencies & font issue
Date: Mon, 31 Jul 2023 22:22:34 +0000
Message-ID: <246444.rc1279941222@nixpkgs.nixlore.dev>
In-Reply-To: <246444.patch.d78c7243b329@nixpkgs.nixlore.dev>
References: <246444@nixpkgs.nixlore.dev> <246444.patch.d78c7243b329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246444#discussion_r1279941222
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/farge/default.nix b/pkgs/tools/misc/farge/default.nix
> @@ -24,14 +25,24 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  # Ensure the following programs are found within $PATH
> +  wrapperPath = with lib; makeBinPath ([
> +    bc
> +    feh
> +    #Needed to fix convert: unable to read font `(null)' @ error/annotate.c/RenderFreetype issue
> +    (imagemagick.override { ghostscriptSupport = true;})
> +    libnotify #Needed for the notify-send function call from the script
> +  ]++ lib.optionals waylandSupport [ grim slurp wl-clipboard ]

```suggestion
  ] ++ lib.optionals waylandSupport [ grim slurp wl-clipboard ]
```
