From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factor-lang: Rewrite builder in preparation for 0.99
Date: Tue, 09 Nov 2021 10:33:00 +0000
Message-ID: <136921.rc745485680@nixpkgs.nixlore.dev>
In-Reply-To: <136921.patch.4f5daac94e7e@nixpkgs.nixlore.dev>
References: <136921@nixpkgs.nixlore.dev> <136921.patch.4f5daac94e7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136921#discussion_r745485680
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/factor-lang/factor98.nix b/pkgs/development/compilers/factor-lang/factor98.nix
> @@ -0,0 +1,178 @@
> [...]
> +  wrapFactor = runtimeLibs:
> +    runCommand (lib.appendToName "with-libs" interpreter).name {
> +      nativeBuildInputs = [ makeWrapper gdk-pixbuf ];
> +      passthru.runtimeLibs = runtimeLibs ++ interpreter.runtimeLibs;
> +    } (wrapFactorSh { from = "${interpreter}/lib/factor/.factor.wrapped";
> +                      to = "$out/bin/factor";
> +                      runtimeLibs = (runtimeLibs ++ interpreter.runtimeLibs);
> +                    });

```suggestion
    } (wrapFactorSh {
      from = "${interpreter}/lib/factor/.factor.wrapped";
      to = "$out/bin/factor";
      runtimeLibs = (runtimeLibs ++ interpreter.runtimeLibs);
    });
```
