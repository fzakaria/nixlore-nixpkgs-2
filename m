From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] renpy: init at 8.0.0
Date: Tue, 12 Jul 2022 13:15:55 +0000
Message-ID: <179990.rc918956442@nixpkgs.nixlore.dev>
In-Reply-To: <179990.patch.b151a79d106b@nixpkgs.nixlore.dev>
References: <179990@nixpkgs.nixlore.dev> <179990.patch.b151a79d106b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179990#discussion_r918956442
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/renpy/default.nix b/pkgs/development/interpreters/renpy/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +    official = False
> +    nightly = False
> +    EOF
> +  '';
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    python module/setup.py build --parallel=$NIX_BUILD_CORES

```suggestion
    ${python.interpreter} module/setup.py build --parallel=$NIX_BUILD_CORES
```
