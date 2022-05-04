From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.mkDerivation Support creating overlay style overridable recursive attribute sets
Date: Wed, 04 May 2022 14:23:48 +0000
Message-ID: <171535.rc864899983@nixpkgs.nixlore.dev>
In-Reply-To: <171535.patch.61b511ea075c@nixpkgs.nixlore.dev>
References: <171535@nixpkgs.nixlore.dev> <171535.patch.61b511ea075c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171535#discussion_r864899983
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/mkDerivation.nix b/pkgs/development/libraries/qt-5/mkDerivation.nix
> @@ -1,17 +1,6 @@
> [...]
> -
> -  };
> -in
> -
> -mkDerivation (args // args_)
> +finalAttrs: (mkDerivation finalAttrs).overrideAttrs(super: {
> +  nativeBuildInputs = (super.nativeBuildInputs or [ ]) ++ [ wrapQtAppsHook ];
> +})

```suggestion
finalAttrs: (mkDerivation finalAttrs).overrideAttrs(previousAttrs: {
  nativeBuildInputs = (previousAttrs.nativeBuildInputs or [ ]) ++ [ wrapQtAppsHook ];
})
```

let's use the naming that's used in the docs
https://github.com/NixOS/nixpkgs/pull/119942/files#diff-c032817f6a62e23767f4c7706e35eef36e8353aa5ba5d6f9bce8c6a8cc0db01dR53
