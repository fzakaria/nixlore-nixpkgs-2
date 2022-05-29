From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pridefetch: init at 1.0.0
Date: Sun, 29 May 2022 21:07:31 +0000
Message-ID: <174095.rc884324374@nixpkgs.nixlore.dev>
In-Reply-To: <174095.patch.f598554c7344@nixpkgs.nixlore.dev>
References: <174095@nixpkgs.nixlore.dev> <174095.patch.f598554c7344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174095#discussion_r884324374
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pridefetch/default.nix b/pkgs/tools/misc/pridefetch/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +      distro
> +    ]))
> +  ];
> +  buildPhase = ''
> +    runHook preBuild
> +    builddir=$(pwd)
> +    pushd src
> +    zip -r $builddir/pridefetch.zip ./*

```suggestion
    pushd src
    zip -r ../pridefetch.zip .
```

Relative paths are fine here but in general, prefer `$PWD` to `$(pwd)`.
