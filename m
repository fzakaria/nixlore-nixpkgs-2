From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gammastep: init at 2.0.1
Date: Mon, 03 Aug 2020 19:13:16 +0000
Message-ID: <94565.rc464610333@nixpkgs.nixlore.dev>
In-Reply-To: <94565.rc464576053@nixpkgs.nixlore.dev>
References: <94565@nixpkgs.nixlore.dev> <94565.rc464576053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94565#discussion_r464610333
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/redshift/default.nix b/pkgs/applications/misc/redshift/default.nix
> @@ -62,10 +68,15 @@ let
> [...]
> +          --replace 'Exec=gammastep' "Exec=$out/bin/gammastep"
> +        substituteInPlace $out/share/applications/gammastep-indicator.desktop \
> +          --replace 'Exec=gammastep-indicator' "Exec=$out/bin/gammastep-indicator"
> +      '' else ''
>          substituteInPlace $out/share/applications/redshift.desktop \
>            --replace 'Exec=redshift' "Exec=$out/bin/redshift"
> -        substituteInPlace $out/share/applications/redshift.desktop \
> +        substituteInPlace $out/share/applications/redshift-gtk.desktop \

Then please add such a comment to the commit message, below `gammastep: init`. And please describe that you reuse `mkRedshift` for `gammastep`.
