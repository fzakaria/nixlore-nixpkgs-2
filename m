From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnudatalanguage: Init at 1.0.0
Date: Sat, 25 Sep 2021 17:06:05 +0000
Message-ID: <107056.rc716071966@nixpkgs.nixlore.dev>
In-Reply-To: <107056.patch.d80b0c01711f@nixpkgs.nixlore.dev>
References: <107056@nixpkgs.nixlore.dev> <107056.patch.d80b0c01711f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107056#discussion_r716071966
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/gnudatalanguage/default.nix b/pkgs/development/interpreters/gnudatalanguage/default.nix
> @@ -0,0 +1,156 @@
> [...]
> +      inherit szip;
> +    })
> +  ));
> +  plplot-with-drivers = (plplot.overrideAttrs (oldAttrs: {
> +    buildInputs = (oldAttrs.buildInputs or []
> +      ++ lib.optional enableWX wxWidgets
> +      ++ lib.optional enableXWin xorg.libX11
> +    );

Same here, it'd be great to edit the `plplot` expression so you could override it here simply with `inherit enableWx enableXWin` and you'd add `wxWidgets` and `xorg.libX11` to a passthru there, so you'd use the same dependencies here.
