From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freefont_ttf: fix build
Date: Sat, 01 Oct 2022 07:56:20 +0000
Message-ID: <193420.rc985066873@nixpkgs.nixlore.dev>
In-Reply-To: <193420.patch.f9bbe9a03c61@nixpkgs.nixlore.dev>
References: <193420@nixpkgs.nixlore.dev> <193420.patch.f9bbe9a03c61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193420#discussion_r985066873
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/freefont-ttf/default.nix b/pkgs/data/fonts/freefont-ttf/default.nix
> @@ -6,8 +6,11 @@ fetchzip rec {
> [...]
>  
>    postFetch = ''
> -    mkdir -p $out/share/fonts
> -    unzip -j $downloadedFile \*.ttf -d $out/share/fonts/truetype
> +    pushd "$out"
> +    mkdir -p share/fonts/truetype
> +    mv *.ttf share/fonts/truetype
> +    rm AUTHORS COPYING CREDITS ChangeLog INSTALL README TROUBLESHOOTING USAGE

better way https://github.com/NixOS/nixpkgs/pull/175381/files#diff-f89545bd2b28825fe76cbe627135fc5959d08128db1ff6b5af2c12113a7d426dR14-R19
