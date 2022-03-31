From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] space-cadet-pinball: fix darwin build
Date: Thu, 31 Mar 2022 01:44:12 +0000
Message-ID: <166506.rc839101073@nixpkgs.nixlore.dev>
In-Reply-To: <166506.patch.d066c1229893@nixpkgs.nixlore.dev>
References: <166506@nixpkgs.nixlore.dev> <166506.patch.d066c1229893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166506#discussion_r839101073
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/space-cadet-pinball/default.nix b/pkgs/games/space-cadet-pinball/default.nix
> @@ -38,15 +38,21 @@ stdenv.mkDerivation rec {
>      SDL2_mixer
>      cmake
>      makeWrapper
> +    Cocoa

Also, this breaks builds on non-darwin systems. Shouldnt something like https://github.com/NixOS/nixpkgs/blob/ce8cbe3c01fd8ee2de526ccd84bbf9b82397a510/pkgs/tools/package-management/nix-index/default.nix#L20
be done instead?
