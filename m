From: "arulagrawal" <arulagrawal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] renameutils: fix package on darwin
Date: Tue, 08 Nov 2022 12:31:27 +0000
Message-ID: <195807.rc1016571923@nixpkgs.nixlore.dev>
In-Reply-To: <195807.rc1016472258@nixpkgs.nixlore.dev>
References: <195807@nixpkgs.nixlore.dev> <195807.rc1016472258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195807#discussion_r1016571923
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

I tried to use the patch to "mark" the places that need to be replaced, since there are other instances of the characters "ls" in the code, running the postPatch substituteInPlace (without the patch) would result in a lot of unintended replacements. If you'd prefer I can still replace them with the non-prefixed versions.

I'm not familiar with package wrapping, so I'm going to have to look into that.
