From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gammastep: init at 2.0.1
Date: Thu, 06 Aug 2020 10:04:43 +0000
Message-ID: <94565.rc466305932@nixpkgs.nixlore.dev>
In-Reply-To: <94565.rc464576053@nixpkgs.nixlore.dev>
References: <94565@nixpkgs.nixlore.dev> <94565.rc464576053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94565#discussion_r466305932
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

I did split the commits this time.

> And please describe that you reuse mkRedshift for gammastep.

IMO commit messages should always explain why, not how (that's what the patch is for).

Also: I appreciate the feedback, I'm just a bit concerned that we waste important time due to [bikeshedding](https://en.wiktionary.org/wiki/bikeshedding) here as all of these changes don't affect the result. But at least it's better documented in the history now :)
