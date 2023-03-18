From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qt-5: add buildPackages.stdenv.cc to nativeBuildInputs
Date: Sat, 18 Mar 2023 15:35:20 +0000
Message-ID: <220310.rc1141037336@nixpkgs.nixlore.dev>
In-Reply-To: <220310.patch.ceb4d990d2b8@nixpkgs.nixlore.dev>
References: <220310@nixpkgs.nixlore.dev> <220310.patch.ceb4d990d2b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220310#discussion_r1141037336
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/qtModule.nix b/pkgs/development/libraries/qt-5/qtModule.nix
> @@ -16,7 +21,12 @@ mkDerivation (args // {
> [...]
>  
> -  nativeBuildInputs = (args.nativeBuildInputs or []) ++ [ perl self.qmake ];
> +  nativeBuildInputs = (args.nativeBuildInputs or [])
> +                      ++ [ perl self.qmake ]
> +                      # `qmake` expects to find `cc` (with no prefix) in the
> +                      # `$PATH`, so the following is needed even if
> +                      # `stdenv.buildPlatform.canExecute stdenv.hostPlatform`
> +                      ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) buildPackages.stdenv.cc;

```suggestion
  nativeBuildInputs = (args.nativeBuildInputs or [])
    ++ [ perl self.qmake ]
    # `qmake` expects to find `cc` (with no prefix) in the
    # `$PATH`, so the following is needed even if
    # `stdenv.buildPlatform.canExecute stdenv.hostPlatform`
    ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) buildPackages.stdenv.cc;
```
