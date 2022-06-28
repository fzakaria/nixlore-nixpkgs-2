From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma5Package.baloo: Unbreak kde-baloo.service startup
Date: Tue, 28 Jun 2022 15:21:35 +0000
Message-ID: <179062.rc908617862@nixpkgs.nixlore.dev>
In-Reply-To: <179062.rc908551424@nixpkgs.nixlore.dev>
References: <179062@nixpkgs.nixlore.dev> <179062.rc908551424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179062#discussion_r908617862
X-GitHub-Login: andrevmatos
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

Just understood what you meant. Yes, the circular dependency is likely a mishap from the baloo developers, it shouldn't depend (even at runtime) from something (plasma-workspace) that depends on kf5.
But either way, I think this impurity is unlikely to get through the review process.
I'd say the correct fix maybe would be to delete the service file from baloo's output, and create another derivation pulling from baloo and plasma-workspace, containing only the fixed service.
