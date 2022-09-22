From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: add comment explaining allowSubstitutes=false
Date: Thu, 22 Sep 2022 15:49:39 +0000
Message-ID: <192205.rc977826777@nixpkgs.nixlore.dev>
In-Reply-To: <192205.patch.53d03e19bf6a@nixpkgs.nixlore.dev>
References: <192205@nixpkgs.nixlore.dev> <192205.patch.53d03e19bf6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192205#discussion_r977826777
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix b/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix
> @@ -117,6 +117,8 @@ stdenv.mkDerivation rec {
>  
>    src = srcs.${stdenv.hostPlatform.system} or (throw "unsupported system: ${stdenv.hostPlatform.system}");
>  
> +  # don't bother checking cache.nixos.org because it isn't built or cached there
> +  # (see meta.hydraPlatforms)
>    preferLocalBuild = true;
>    allowSubstitutes = false;

This is only true for the wrapper which indeed can be faster build locally and does not necessarily need to be cached on hydra but we want to remove meta.hydraPlatforms to cache the src tarball.
