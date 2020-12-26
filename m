From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfsprogs: 4.19 -> 5.10
Date: Sat, 26 Dec 2020 07:37:50 +0000
Message-ID: <107597.rc548955282@nixpkgs.nixlore.dev>
In-Reply-To: <107597.patch.a2267f6341b9@nixpkgs.nixlore.dev>
References: <107597@nixpkgs.nixlore.dev> <107597.patch.a2267f6341b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107597#discussion_r548955282
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/xfsprogs/default.nix b/pkgs/tools/filesystems/xfsprogs/default.nix
> @@ -26,26 +18,23 @@ stdenv.mkDerivation rec {
> [...]
> -    (gentooPatch "xfsprogs-4.9.0-underlinking.patch" "1r7l8jphspy14i43zbfnjrnyrdm4cpgyfchblascxylmans0gci7")
> -  ];
> -
>    preConfigure = ''
> -    sed -i Makefile -e '/cp include.install-sh/d'
> +    for file in scrub/{xfs_scrub_all.cron.in,xfs_scrub@.service.in,xfs_scrub_all.service.in}; do
> +      substituteInPlace "$file" \
> +        --replace '@sbindir@' '/run/current-system/sw/bin'

Maybe add a comment why you use an `/run/current-system` rather than a path to nix store.
