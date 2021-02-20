From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: unzip buildInputs to nativeBuildInputs
Date: Sat, 20 Feb 2021 16:30:36 +0000
Message-ID: <112302.rc579677581@nixpkgs.nixlore.dev>
In-Reply-To: <112302.patch.068e264e6adc@nixpkgs.nixlore.dev>
References: <112302@nixpkgs.nixlore.dev> <112302.patch.068e264e6adc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112302#discussion_r579677581
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -60,14 +60,11 @@ in
>        '';
>      };
>  
> -    buildInputs = (if stdenv.isDarwin
> -      then [ unzip ]
> -      else [ gtk2 at-spi2-atk wrapGAppsHook ] ++ atomEnv.packages)
> -        ++ [ libsecret libXScrnSaver ];
> +    buildInputs = [ gtk2 at-spi2-atk wrapGAppsHook ] ++ atomEnv.packages ++ [ libsecret libXScrnSaver ];

```suggestion
    buildInputs = [ libsecret libXScrnSaver ]
      ++ lib.optionals (!stdenv.isDarwin) ([ gtk2 at-spi2-atk wrapGAppsHook ] ++ atomEnv.packages);
```
