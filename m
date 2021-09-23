From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnudatalanguage: Init at 1.0.0
Date: Thu, 23 Sep 2021 19:05:07 +0000
Message-ID: <107056.rc715075816@nixpkgs.nixlore.dev>
In-Reply-To: <107056.patch.d80b0c01711f@nixpkgs.nixlore.dev>
References: <107056@nixpkgs.nixlore.dev> <107056.patch.d80b0c01711f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107056#discussion_r715075816
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/gnudatalanguage/default.nix b/pkgs/development/interpreters/gnudatalanguage/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +let
> +  enablePlplotDrivers = enableWX || enableXWin;
> +  plplot-with-drivers = plplot.overrideAttrs (oldAttrs: {
> +    buildInputs =
> +    (oldAttrs.buildInputs or [])
> +    ++ (lib.optional enableWX wxWidgets)
> +    ++ (lib.optional enableXWin xorg.libX11);
> +  });

```suggestion
    buildInputs =(oldAttrs.buildInputs or []
      ++ lib.optional enableWX wxWidgets
      ++ lib.optional enableXWin xorg.libX11;
  });
```
