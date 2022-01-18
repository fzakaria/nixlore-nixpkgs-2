From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ronn: make manpages reproducible
Date: Tue, 18 Jan 2022 07:56:52 +0000
Message-ID: <155363.rc786489631@nixpkgs.nixlore.dev>
In-Reply-To: <155363.rc786174894@nixpkgs.nixlore.dev>
References: <155363@nixpkgs.nixlore.dev> <155363.rc786174894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155363#discussion_r786489631
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ronn/gemset.nix b/pkgs/development/tools/ronn/gemset.nix
> @@ -22,6 +22,11 @@
>        type = "gem";
>      };
>      version = "2.2.0.1";
> +    # Disable randomized mangling to make ronn's outputs reproducible
> +    dontBuild = false;
> +    postPatch = ''
> +      substituteInPlace ext/generate.c --replace '#if DEBIAN_GLITCH' '#if 1'
> +    '';

This is best handled in pkgs/development/ruby-modules/gem-config/default.nix so all packages can benefit from the fix.

In terms of changing the build flag, usually, this is done by passing the appropriate "buildFlags" attribute.
