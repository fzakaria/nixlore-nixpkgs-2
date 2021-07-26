From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Package gprbuild, xmlada, gnatcoll-* and properly build ada-mode
Date: Mon, 26 Jul 2021 15:08:10 +0000
Message-ID: <131076.rc676694265@nixpkgs.nixlore.dev>
In-Reply-To: <131076@nixpkgs.nixlore.dev>
References: <131076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131076#discussion_r676694265
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gnatcoll/bindings.nix b/pkgs/development/libraries/gnatcoll/bindings.nix
> @@ -0,0 +1,88 @@
> [...]
> +  # except for readline (since it is GPL w/o exceptions)
> +  buildFlags = lib.optionals (component == "readline") [
> +    "--accept-gpl"
> +  ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    python3 ${component}/setup.py build $buildFlags

```suggestion
    ${python.interpreter} ${component}/setup.py build $buildFlags
```
just to be sure :)
