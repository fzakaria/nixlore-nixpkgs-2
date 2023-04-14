From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pythonocc-core: skip bulk update
Date: Fri, 14 Apr 2023 12:12:39 +0000
Message-ID: <226020.rc1166757995@nixpkgs.nixlore.dev>
In-Reply-To: <226020.patch.53b43eacde25@nixpkgs.nixlore.dev>
References: <226020@nixpkgs.nixlore.dev> <226020.patch.53b43eacde25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226020#discussion_r1166757995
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
> +    # `opencascade-occt`, and including it in the bulk updates often breaks it.
> +    # update:

```suggestion
```
