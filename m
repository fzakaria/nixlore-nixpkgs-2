From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libamplsolver: add darwin support
Date: Tue, 16 Aug 2022 13:01:18 +0000
Message-ID: <186878.rc946749039@nixpkgs.nixlore.dev>
In-Reply-To: <186878.patch.e3b315699534@nixpkgs.nixlore.dev>
References: <186878@nixpkgs.nixlore.dev> <186878.patch.e3b315699534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186878#discussion_r946749039
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/libamplsolver/default.nix b/pkgs/development/libraries/science/math/libamplsolver/default.nix
> @@ -9,19 +9,23 @@ stdenv.mkDerivation rec {
> [...]
> +      })
> +    ]
> +  else
> +    [ ./libamplsolver-darwin.patch ];
>  
>    installPhase = ''
>      runHook preInstall
>      pushd sys.`uname -m`.`uname -s`

```suggestion
    pushd sys.$(uname -m).$(uname -s)
```
