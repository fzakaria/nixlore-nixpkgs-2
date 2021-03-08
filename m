From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bindfs: enable darwin
Date: Mon, 08 Mar 2021 09:31:23 +0000
Message-ID: <115319.rc589280686@nixpkgs.nixlore.dev>
In-Reply-To: <115319.rc589096186@nixpkgs.nixlore.dev>
References: <115319@nixpkgs.nixlore.dev> <115319.rc589096186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115319#discussion_r589280686
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bindfs/default.nix b/pkgs/tools/filesystems/bindfs/default.nix
> @@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ fuse ];
> +  buildInputs = [ (if stdenv.isDarwin then osxfuse else fuse) ];

Reformatted. I use https://github.com/nix-community/nixpkgs-fmt to format code on save and it produce quite decent results, at some point it may be accepted as a default formatter for that repo (that's stated as its goal in the readme).
So probably it's better not to deviate much from the formatting produced by nixpkgs-fmt to decrease the size of the diff in future and don't have endless wars on format preferences.
