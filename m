From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sigrok and friends: Update to nightly
Date: Sun, 26 Nov 2023 13:40:39 +0000
Message-ID: <259629.rc1405402130@nixpkgs.nixlore.dev>
In-Reply-To: <259629.patch.02d03612a6a7@nixpkgs.nixlore.dev>
References: <259629@nixpkgs.nixlore.dev> <259629.patch.02d03612a6a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259629#discussion_r1405402130
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/libsigrok/default.nix b/pkgs/development/tools/libsigrok/default.nix
> @@ -19,16 +20,17 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "https://sigrok.org/download/source/${pname}/${pname}-${version}.tar.gz";
> -    sha256 = "0g6fl684bpqm5p2z4j12c62m45j1dircznjina63w392ns81yd2d";
> +  src = fetchgit {
> +    url = "git://sigrok.org/${pname}";
> +    rev = "201bd256a8aa85035423023914889fe9f5db52db";
> +    hash = "sha256-A1gH07bmNeiFM/yTQ6fE75mrMhGHC+kps7zy6zI51E4=";

You updated the version and the commit message, but not the source `rev` and `hash`, which are the same as for the 2023-10-18 version ([this commit](https://sigrok.org/gitweb/?p=libsigrok.git;a=commit;h=201bd256a8aa85035423023914889fe9f5db52db)). You must update `rev` and `hash`, too.
