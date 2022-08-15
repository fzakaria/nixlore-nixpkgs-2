From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbluray: fix various java related issues
Date: Mon, 15 Aug 2022 18:36:46 +0000
Message-ID: <186474.rc946021236@nixpkgs.nixlore.dev>
In-Reply-To: <186474.rc945210739@nixpkgs.nixlore.dev>
References: <186474@nixpkgs.nixlore.dev> <186474.rc945210739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186474#discussion_r946021236
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libbluray/default.nix b/pkgs/development/libraries/libbluray/default.nix
> @@ -20,7 +20,10 @@ stdenv.mkDerivation rec {
> [...]
> -  patches = optional withJava ./BDJ-JARFILE-path.patch;
> +  patches = [
> +    (optional withJava ./BDJ-JARFILE-path.patch)
> +    (optional withJava ./libbluray-1.3.1-Fix-build-failure-after-Oracle-Java-CPU-for-April-2022.patch)
> +  ];
>  
>    nativeBuildInputs = [ pkg-config autoreconfHook ]
>                        ++ optionals withJava [ ant ]

> No, but it is nice to gradually improve things and not keep old outdated things.

I'm not sure why you focused on just that attribute, then -- there are multiple with the same formatting. There is no point in changing one of them and not the rest, and it's not even code that's touched by this PR. Reformatting in a separate commit would be nice, but it's not required.
