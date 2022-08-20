From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyqt5: fix build for aarch64-darwin
Date: Sat, 20 Aug 2022 18:01:30 +0000
Message-ID: <186612.rc950724252@nixpkgs.nixlore.dev>
In-Reply-To: <186612.patch.57c6962509b2@nixpkgs.nixlore.dev>
References: <186612@nixpkgs.nixlore.dev> <186612.patch.57c6962509b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186612#discussion_r950724252
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt/5.x.nix b/pkgs/development/python-modules/pyqt/5.x.nix
> @@ -37,11 +38,19 @@ buildPythonPackage rec {
> [...]
>      verbose = true
> +  ''
> +  # Due to bug in SIP .whl name generation we have to bump minimal macos sdk upto 11.0 for
> +  # aarch64-darwin. This patch can be removed once SIP will fix it in upstream,
> +  # see https://github.com/NixOS/nixpkgs/pull/186612#issuecomment-1214635456.
> +  + lib.optionals (stdenv.isDarwin && stdenv.isAarch64) ''
> +    minimum-macos-version = "11.0"
> +  '' + ''

`lib.optionals` is for lists
```suggestion
  + lib.optionalString (stdenv.isDarwin && stdenv.isAarch64) ''
    minimum-macos-version = "11.0"
  '' + ''
```
