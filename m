From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ArchiSteamFarm: 4.3.1.0 -> 5.1.5.3, use buildDotnetModule
Date: Sat, 13 Nov 2021 12:38:10 +0000
Message-ID: <145542.rc748719660@nixpkgs.nixlore.dev>
In-Reply-To: <145542.patch.5a633507c23e@nixpkgs.nixlore.dev>
References: <145542@nixpkgs.nixlore.dev> <145542.patch.5a633507c23e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145542#discussion_r748719660
X-GitHub-Login: SuperSandro2000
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

If you supply the flag a second time does it get overwritten?
