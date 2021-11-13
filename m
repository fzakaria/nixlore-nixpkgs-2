From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ArchiSteamFarm: 4.3.1.0 -> 5.1.5.3, use buildDotnetModule
Date: Sat, 13 Nov 2021 15:02:45 +0000
Message-ID: <145542.rc748731933@nixpkgs.nixlore.dev>
In-Reply-To: <145542.rc748719660@nixpkgs.nixlore.dev>
References: <145542@nixpkgs.nixlore.dev> <145542.rc748719660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145542#discussion_r748731933
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ArchiSteamFarm/default.nix b/pkgs/applications/misc/ArchiSteamFarm/default.nix
> @@ -1,42 +1,52 @@
> [...]
> -      --run "[ -d plugins ] || cp --no-preserve=mode -r $dist/plugins ." \
> -      --run "ln -sf $dist/www ."
> +  doCheck = true;
> +
> +  preInstall = ''
> +    # A mutable path, with this directory tree must be set. By default, this would point at the nix store causing errors.
> +    makeWrapperArgs+=(
> +      --add-flags "--path ~/.config/archisteamfarm"

Note that an env variable is also supported according to the documentation, though when setting that instead of the flag you get read-only filesystem errors.
