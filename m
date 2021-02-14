From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pciutils: use database from hwinfo which is easier to update
Date: Sun, 14 Feb 2021 22:02:03 +0000
Message-ID: <113151.rc575871230@nixpkgs.nixlore.dev>
In-Reply-To: <113151.rc575866027@nixpkgs.nixlore.dev>
References: <113151@nixpkgs.nixlore.dev> <113151.rc575866027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113151#discussion_r575871230
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/pciutils/default.nix b/pkgs/tools/system/pciutils/default.nix
> @@ -11,7 +12,7 @@ stdenv.mkDerivation rec {
>      sha256 = "1ss0rnfsx8gvqjxaji4mvbhf9xyih4cadmgadbwwv8mnx1xvjh4x";
>    };
>  
> -  nativeBuildInputs = [ pkg-config ];
> +  nativeBuildInputs = [ pkg-config hwdata ];

It wouldn't add a runtime dependency; those are computed by scanning the results.  But we don't need to add it anywhere.  It will become a build-time dependency just because it's used in some of the phases.
