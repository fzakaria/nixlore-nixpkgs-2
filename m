From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netplan: 0.101 -> 0.103, fix package
Date: Wed, 13 Oct 2021 17:47:02 +0000
Message-ID: <141538.rc728311412@nixpkgs.nixlore.dev>
In-Reply-To: <141538.patch.054d6d948618@nixpkgs.nixlore.dev>
References: <141538@nixpkgs.nixlore.dev> <141538.patch.054d6d948618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141538#discussion_r728311412
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/netplan/default.nix b/pkgs/tools/admin/netplan/default.nix
> @@ -55,6 +55,9 @@ stdenv.mkDerivation rec {
>      "BASH_COMPLETIONS_DIR=share/bash-completion/completions"
>    ];
>  
> +  # remove once fixed
> +  NIX_CFLAGS_COMPILE = [ "-Wno-error=deprecated-declarations" ];

this package shouldn't be setting -Werror in the first place, I'd say to patch that out entirely. they even do the same in the upstream specfile, lol https://github.com/canonical/netplan/blob/ee0d5df7b1dfbc3197865f02c724204b955e0e58/rpm/netplan.spec#L81
