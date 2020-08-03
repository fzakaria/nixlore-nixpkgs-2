From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gammastep: init at 2.0.1
Date: Mon, 03 Aug 2020 19:03:21 +0000
Message-ID: <94565.rc464605740@nixpkgs.nixlore.dev>
In-Reply-To: <94565.rc464576053@nixpkgs.nixlore.dev>
References: <94565@nixpkgs.nixlore.dev> <94565.rc464576053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94565#discussion_r464605740
X-GitHub-Login: primeos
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

Oh well, I could consider doing that but I don't really see the point tbh. It's a trivial "fix" and it was working perfectly fine without it. Generally I agree, but I'm not sure if it's really worth a separate commit in this case.
