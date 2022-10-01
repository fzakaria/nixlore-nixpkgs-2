From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] appimageTools: usability improvements and cleanup
Date: Sat, 01 Oct 2022 21:34:26 +0000
Message-ID: <191718.rc985147198@nixpkgs.nixlore.dev>
In-Reply-To: <191718.patch.667f1e1022de@nixpkgs.nixlore.dev>
References: <191718@nixpkgs.nixlore.dev> <191718.patch.667f1e1022de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191718#discussion_r985147198
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
> @@ -7,11 +7,17 @@
> [...]
>  }:
>  
>  rec {
> -  appimage-exec = pkgs.substituteAll {
> +  # for compatibility, deprecated. TODO: find a clean way to add these to top-level/aliases.nix
> +  extractType1 = extract;
> +  extractType2 = extract;
> +  wrapType1 = wrapType2;

This is not possible with top-level/aliases.nix but we can use ``config.allowAliases``.
