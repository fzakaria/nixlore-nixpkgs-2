From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt-5: add qtWrapAllExecutables flag, default for Darwin
Date: Tue, 27 Jul 2021 09:05:16 +0000
Message-ID: <131378.rc677262417@nixpkgs.nixlore.dev>
In-Reply-To: <131378.patch.9462675f70d4@nixpkgs.nixlore.dev>
References: <131378@nixpkgs.nixlore.dev> <131378.patch.9462675f70d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131378#discussion_r677262417
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.12/default.nix b/pkgs/development/libraries/qt-5/5.12/default.nix
> @@ -121,7 +121,7 @@ let
>        # to avoid cyclic dependencies between Qt modules.
>        mkDerivation =
>          import ../mkDerivation.nix
> -        { inherit lib; inherit debug; wrapQtAppsHook = null; }
> +        { inherit stdenv; inherit lib; inherit debug; wrapQtAppsHook = null; }

```suggestion
        { inherit stdenv lib debug; wrapQtAppsHook = null; }
```
