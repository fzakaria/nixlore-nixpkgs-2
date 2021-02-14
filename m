From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pciutils: use database from hwinfo which is easier to update
Date: Sun, 14 Feb 2021 21:23:16 +0000
Message-ID: <113151.rc575866532@nixpkgs.nixlore.dev>
In-Reply-To: <113151.rc575866027@nixpkgs.nixlore.dev>
References: <113151@nixpkgs.nixlore.dev> <113151.rc575866027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113151#discussion_r575866532
X-GitHub-Login: iblech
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

Ah right. I agree it's unnecessary in nativeBuildInputs, as the compilation process doesn't require hwdata. However, it shouldn't be added as a normal dependency, right? Else we draw in the full closure of hwdata which we don't require. We need just one file from hwdata.
