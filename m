From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nghttp2: 1.51.0 -> 1.54.0
Date: Wed, 07 Jun 2023 20:30:47 +0000
Message-ID: <234676.rc1222124126@nixpkgs.nixlore.dev>
In-Reply-To: <234676.patch.830db0d715f1@nixpkgs.nixlore.dev>
References: <234676@nixpkgs.nixlore.dev> <234676.patch.830db0d715f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234676#discussion_r1222124126
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nghttp2/default.nix b/pkgs/development/libraries/nghttp2/default.nix
> @@ -27,41 +27,39 @@
> [...]
> -  outputs = [ "bin" "out" "dev" "lib" ]
> -    ++ lib.optionals (enablePython) [ "python" ];
> +  outputs = [ "out" "dev" "lib" "doc" "man" ];
>  
>    nativeBuildInputs = [ pkg-config ]
> -    ++ lib.optionals (enableApp) [ installShellFiles ]
> -    ++ lib.optionals (enablePython) [ python3Packages.cython ];
> +    ++ lib.optionals (enableApp) [ installShellFiles ];

```suggestion
    ++ lib.optionals enableApp [ installShellFiles ];
```
all of those are noops

```suggestion
    ++ lib.optional enableApp installShellFiles;
```
or so
