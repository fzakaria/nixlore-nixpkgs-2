From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pythonocc-core: skip bulk update
Date: Fri, 14 Apr 2023 11:59:53 +0000
Message-ID: <226020.rc1166744763@nixpkgs.nixlore.dev>
In-Reply-To: <226020.patch.53b43eacde25@nixpkgs.nixlore.dev>
References: <226020@nixpkgs.nixlore.dev> <226020.patch.53b43eacde25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226020#discussion_r1166744763
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pythonocc-core/default.nix b/pkgs/development/python-modules/pythonocc-core/default.nix
> @@ -48,6 +48,13 @@ stdenv.mkDerivation rec {
>      "-DPYTHONOCC_WRAP_SMESH=TRUE"
>    ];
>  
> +  passthru = {
> +    # `python3Packages.pythonocc-core` must be updated in tandem with
> +    # `opencascade-occt`, so it does not make sense to include it in the build

```suggestion
    # `opencascade-occt`, and including it in the bulk updates often breaks it.
```
