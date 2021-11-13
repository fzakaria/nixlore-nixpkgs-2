From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ArchiSteamFarm: 4.3.1.0 -> 5.1.5.3, use buildDotnetModule
Date: Sat, 13 Nov 2021 12:42:22 +0000
Message-ID: <145542.rc748720068@nixpkgs.nixlore.dev>
In-Reply-To: <145542.rc748719660@nixpkgs.nixlore.dev>
References: <145542@nixpkgs.nixlore.dev> <145542.rc748719660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145542#discussion_r748720068
X-GitHub-Login: legendofmiracles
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

It does, I'm working on a NixOS module for ASF and make heavy use of --path
