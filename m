From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kicad.libraries.packages3d: reduce size to allow caching
Date: Tue, 15 Aug 2023 22:02:31 +0000
Message-ID: <248517.rc1295175483@nixpkgs.nixlore.dev>
In-Reply-To: <248517.patch.2ebbccda069b@nixpkgs.nixlore.dev>
References: <248517@nixpkgs.nixlore.dev> <248517.patch.2ebbccda069b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248517#discussion_r1295175483
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
> @@ -229,18 +229,9 @@ stdenv.mkDerivation rec {
> [...]
> -    maintainers = with lib.maintainers; [ evils kiwi ];
> -    # kicad is cross platform
> +    maintainers = with lib.maintainers; [ evils ];
>      platforms = lib.platforms.all;
>      broken = stdenv.isDarwin;
> -
> -    hydraPlatforms = if (with3d) then [ ] else platforms;
> -    # We can't download the 3d models on Hydra,

this comment makes it sound like the downloading itself is the issue
TBD if this actually works on hydra now...
