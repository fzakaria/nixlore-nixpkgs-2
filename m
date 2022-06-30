From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma5Package.baloo: Unbreak kde-baloo.service startup
Date: Thu, 30 Jun 2022 17:55:44 +0000
Message-ID: <179062.rc911306184@nixpkgs.nixlore.dev>
In-Reply-To: <179062.rc908551424@nixpkgs.nixlore.dev>
References: <179062@nixpkgs.nixlore.dev> <179062.rc908551424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179062#discussion_r911306184
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kde-frameworks/baloo.nix b/pkgs/development/libraries/kde-frameworks/baloo.nix
> @@ -14,4 +14,12 @@ mkDerivation {
> [...]
>    propagatedBuildInputs = [ kcoreaddons kfilemetadata qtbase ];
> +
> +  # kde-baloo.service uses `ExecCondition=@KDE_INSTALL_FULL_BINDIR@/kde-systemd-start-condition ...`
> +  # which comes from the "plasma-workspace" derivation, but KDE_INSTALL_* all point at the "baloo" one
> +  # (`${lib.getBin pkgs.plasma-workspace}` would cause infinite recursion)
> +  postUnpack = ''
> +    substituteInPlace "$sourceRoot"/src/file/kde-baloo.service.in \
> +      --replace @KDE_INSTALL_FULL_BINDIR@ /run/current-system/sw/bin

Adding to that, `git grep /run/current-system/sw/bin pkgs/` shows quite a few deliberate usages of this impurity.
I think this is fine.
