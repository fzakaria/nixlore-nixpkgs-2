From: "arulagrawal" <arulagrawal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] renameutils: fix package on darwin
Date: Fri, 11 Nov 2022 20:57:14 +0000
Message-ID: <195807.rc1020553760@nixpkgs.nixlore.dev>
In-Reply-To: <195807.rc1016472258@nixpkgs.nixlore.dev>
References: <195807@nixpkgs.nixlore.dev> <195807.rc1016472258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195807#discussion_r1020553760
X-GitHub-Login: arulagrawal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/renameutils/default.nix b/pkgs/tools/misc/renameutils/default.nix
> @@ -9,9 +9,25 @@ stdenv.mkDerivation rec {
>      sha256 = "18xlkr56jdyajjihcmfqlyyanzyiqqlzbhrm6695mkvw081g1lnb";
>    };
>  
> -  patches = [ ./install-exec.patch ];
> +  patches = [ ./install-exec.patch ] ++ lib.optionals stdenv.isDarwin [ ./darwin.patch ];

I have removed the patch in favour of doing the substitutions directly in the postpatch substituteInPlace.
