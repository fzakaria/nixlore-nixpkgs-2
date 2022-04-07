From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xedit: fix build on darwin
Date: Thu, 07 Apr 2022 12:46:46 +0000
Message-ID: <167634.rc845092250@nixpkgs.nixlore.dev>
In-Reply-To: <167634.patch.ab76f3220da5@nixpkgs.nixlore.dev>
References: <167634@nixpkgs.nixlore.dev> <167634.patch.ab76f3220da5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167634#discussion_r845092250
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/xedit/default.nix b/pkgs/applications/editors/xedit/default.nix
> @@ -22,6 +22,12 @@ stdenv.mkDerivation rec {
>      sha256 = "0b5ic13aasv6zh20v2k7zyxsqbnsxfq5rs3w8nwzl1gklmgrjxa3";
>    };
>  
> +  postPatch = lib.optionalString stdenv.isDarwin ''

Please add a comment about why this is needed and if there's a upstream issue for it
