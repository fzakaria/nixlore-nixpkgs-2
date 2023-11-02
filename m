From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turtlevcs: init at 0.6
Date: Thu, 02 Nov 2023 21:58:05 +0000
Message-ID: <257062.rc1380823816@nixpkgs.nixlore.dev>
In-Reply-To: <257062.patch.096980bd879c@nixpkgs.nixlore.dev>
References: <257062@nixpkgs.nixlore.dev> <257062.patch.096980bd879c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257062#discussion_r1380823816
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/turtle/package.nix b/pkgs/by-name/tu/turtle/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    turtlevcs
> +  ];
> +
> +  dontWrapGApps = true;
> +  preFixup = ''
> +    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
> +    # pass on python with the turtlevcs module
> +    makeWrapperArgs+=( --set PYTHON ${python3.withPackages (_: [turtlevcs])}/bin/python)

did you try (instead of using the approach of splitting the package in two) to set `$out` as suffix or prefix to the makeWrapper, for example `--prefix PYTHONPATH : $out/${python3.sitePackages}`
