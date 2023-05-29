From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] conky: 1.13.1 -> 1.18.0
Date: Mon, 29 May 2023 23:02:13 +0000
Message-ID: <217224.rc1209584261@nixpkgs.nixlore.dev>
In-Reply-To: <217224.patch.eb258290305a@nixpkgs.nixlore.dev>
References: <217224@nixpkgs.nixlore.dev> <217224.patch.eb258290305a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217224#discussion_r1209584261
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/conky/default.nix b/pkgs/os-specific/linux/conky/default.nix
> @@ -67,22 +67,25 @@ with lib;
> [...]
> +    sha256 = "sha256-a0RGgX325NztDcQwg9+ibxOstU0MSS3eSTaljgt9qPQ=";
>    };
>  
> +  # For some reason -Werror is on by default, causing the project to fail compilation.
> +  buildPhase = ''
> +    make
> +  '';
> +  NIX_CFLAGS_COMPILE = "-Wno-error";

```suggestion
  env.NIX_CFLAGS_COMPILE = "-Wno-error";
```

it builds fine for me without the `buildPhase` part. also since #217206 i believe we prefer to specify `NIX_CFLAGS_COMPILE` via the `env` attrset.

if you could move this down to the same area we set `NIX_LDFLAGS` in this file that'd be nice too. other than that looks good!
