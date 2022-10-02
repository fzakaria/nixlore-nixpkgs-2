From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] appimageTools: usability improvements and cleanup
Date: Sun, 02 Oct 2022 19:20:22 +0000
Message-ID: <191718.rc985283851@nixpkgs.nixlore.dev>
In-Reply-To: <191718.rc985147198@nixpkgs.nixlore.dev>
References: <191718@nixpkgs.nixlore.dev> <191718.rc985147198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191718#discussion_r985283851
X-GitHub-Login: IvarWithoutBones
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

Updated the comment. I'll use `allowAliases` in a future PR when I have time to switch over the existing appimage derivations.
