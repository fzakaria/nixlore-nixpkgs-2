From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asymptote: fix build on aarch64-darwin
Date: Wed, 09 Nov 2022 14:07:24 +0000
Message-ID: <199258.rc1017984827@nixpkgs.nixlore.dev>
In-Reply-To: <199258.rc1012700920@nixpkgs.nixlore.dev>
References: <199258@nixpkgs.nixlore.dev> <199258.rc1012700920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199258#discussion_r1017984827
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2164,7 +2164,6 @@ with pkgs;
>  
>    asymptote = callPackage ../tools/graphics/asymptote {
>      texLive = texlive.combine { inherit (texlive) scheme-small epsf cm-super texinfo media9 ocgx2; };
> -    gsl = gsl_1;

I'm guessing gsl-devel [here](https://github.com/vectorgraphics/asymptote/blob/master/asymptote.spec) meant gsl_1 before 2019. Other distributions migrated to gsl 2 [a long time ago](https://packages.debian.org/source/stretch/asymptote).
