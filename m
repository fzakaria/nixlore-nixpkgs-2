From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neomutt: enable on darwin
Date: Sat, 27 Jun 2020 18:54:02 +0000
Message-ID: <91637.rc446556070@nixpkgs.nixlore.dev>
In-Reply-To: <91637.rc446517253@nixpkgs.nixlore.dev>
References: <91637@nixpkgs.nixlore.dev> <91637.rc446517253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91637#discussion_r446556070
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/elinks/default.nix b/pkgs/applications/networking/browsers/elinks/default.nix
> @@ -23,7 +24,15 @@ stdenv.mkDerivation {
> [...]
>    ];
> 
> -  buildInputs = [ ncurses xlibsWrapper bzip2 zlib openssl spidermonkey gpm ]
> +  postPatch = (stdenv.lib.optional stdenv.isDarwin) ''
> +    patch -p0 < ${fetchpatch {
> +      url = "https://raw.githubusercontent.com/macports/macports-ports/72bed7749e76b9092ddd8d9fe2d8449c5afb1d71/www/elinks/files/patch-perl.diff";
> +      sha256 = "14q9hk3kg2n2r5b062hvrladp7b4yzysvhq07903w9kpg4zdbyqh";
> +    }}

Sorry, I've missed that there are multiple patches. LGTM then :+1:
