From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redux: init at 1.2.2
Date: Mon, 24 Jan 2022 20:32:54 +0000
Message-ID: <156595.rc791128887@nixpkgs.nixlore.dev>
In-Reply-To: <156595.r861484864@nixpkgs.nixlore.dev>
References: <156595@nixpkgs.nixlore.dev> <156595.r861484864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156595#discussion_r791128887
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/redux/default.nix b/pkgs/applications/audio/redux/default.nix
> @@ -0,0 +1,53 @@
> +{ lib, stdenv, fetchurl, libX11, alsa-lib, releasePath ? null }:
> +
> +# To use the full release version (same as renoise):
> +# 1) Sign into https://backstage.renoise.com and download the release version to some stable location.
> +# 2) Override the releasePath attribute to point to the location of the newly downloaded bundle.
> +
> +let
> +  urlVersion = lib.replaceStrings [ "." ] [ "_" ];

I think we should just do this in the URL directly, this looks a bit less clean IMO. That'd also be more consistent with the rest of nixpkgs.
