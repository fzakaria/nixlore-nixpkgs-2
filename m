From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive: 2022 -> 2023
Date: Mon, 27 Mar 2023 00:05:43 +0000
Message-ID: <222142.c1484283757@nixpkgs.nixlore.dev>
In-Reply-To: <222142@nixpkgs.nixlore.dev>
References: <222142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222142#issuecomment-1484283757
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hm, having to wait until after the release of nixos-23-11 to update to texlive-2023 is unfortunate, but I understand that we don't want to hit users not using a binary cache to hit texlive.info too hard.
> 
> What about the following: We update to texlive-2023 now, but try to download the files form the "frozen" mirror first anyway, i.e. we set
> 
> ```
>   urlPrefixes = [
>     # the prior tlnet-final snapshot
>     "http://ftp.math.utah.edu/pub/tex/historic/systems/texlive/2022/tlnet-final/archive"
>     # Daily snapshots hosted by one of the texlive release managers
>     "https://texlive.info/tlnet-archive/${snapshot.year}/${snapshot.month}/${snapshot.day}/tlnet/archive"
>   ];
> ```
> 
> Since most of the files haven't changed since 2022-final, only a handful af smaller files would have to be downloaded from texlive.info. [fetchurl](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchurl/builder.sh) tries the supplied urls in order.

I don't think it's worth doubling the requests and risking hash mismatches.
