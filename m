From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] treewide: use finalAttrs in all packages I maintain
Date: Mon, 18 Sep 2023 18:12:49 +0000
Message-ID: <255902.rc1329110648@nixpkgs.nixlore.dev>
In-Reply-To: <255902.patch.a0913132c49d@nixpkgs.nixlore.dev>
References: <255902@nixpkgs.nixlore.dev> <255902.patch.a0913132c49d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255902#discussion_r1329110648
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/default.nix b/pkgs/development/interpreters/octave/default.nix
> @@ -57,14 +54,14 @@
>  , qtbase ? null
>  , qtsvg ? null
>  , qtscript ? null
> +, wrapQtAppsHook ? null

BTW There's some cleanup to do here regarding the nulls as they're not doing anything because they're filled in automatically with callPackage.

The `optionals` in buildInputs,nativeBuildInputs checking for null are unnecessary because if a user overrides something to null then it does not matter if it's in buildInputs.

`null` as default values for attrs in nixpkgs is legacy cruft.
