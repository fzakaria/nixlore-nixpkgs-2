From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.doas: fix build
Date: Mon, 07 Nov 2022 15:39:54 +0000
Message-ID: <199859.rc1015576824@nixpkgs.nixlore.dev>
In-Reply-To: <199859.patch.fa5cf5ac5340@nixpkgs.nixlore.dev>
References: <199859@nixpkgs.nixlore.dev> <199859.patch.fa5cf5ac5340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199859#discussion_r1015576824
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/doas/default.nix b/pkgs/tools/security/doas/default.nix
> @@ -34,8 +31,14 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
> +  # Standard environment supports "dontDisableStatic" knob, but has no
> +  # equivalent for "--disable-shared", so I have to patch "configure"
> +  # script instead.
>    postPatch = ''
>      sed -i '/\(chown\|chmod\)/d' GNUmakefile
> +    sed -i '/unknown option/d' configure

Is there any chance you could create a patch for the configure file and just add `--disable-shared` as a no-op flag, instead of removing the "error on unknown option" catchall branch?
