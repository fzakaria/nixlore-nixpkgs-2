From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbluray: fix various java related issues
Date: Mon, 15 Aug 2022 13:14:01 +0000
Message-ID: <186474.rc945717196@nixpkgs.nixlore.dev>
In-Reply-To: <186474.rc945210739@nixpkgs.nixlore.dev>
References: <186474@nixpkgs.nixlore.dev> <186474.rc945210739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186474#discussion_r945717196
X-GitHub-Login: SuperSandro2000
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

> This isn't code I committed. Shouldn't this be done in a separate commit/PR instead?

Just do it here, its fine. Especially another PR for that is overkill.

---

> But either way, this isn't code this change touched, so do we really have to reformat it? Plenty of files around Nixpkgs use bespoke formatting, and I don't touch it if I don't have to, only focusing on what I change.

No, but it is nice to gradually improve things and not keep old outdated things.
