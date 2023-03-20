From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive: 2022 -> 2023
Date: Mon, 20 Mar 2023 20:37:39 +0000
Message-ID: <222142.c1476898047@nixpkgs.nixlore.dev>
In-Reply-To: <222142@nixpkgs.nixlore.dev>
References: <222142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222142#issuecomment-1476898047
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

I believe that breaks `find-tarballs`, which only tries the first mirror and gives up if it doesn't work. And this is where find-tarballs would be most useful! Otherwise I would have proposed to always keep CTAN before `texlive.info`. The right answer, of course, would be to fix `find-tarballs` (and maybe it is already fixed, I haven't checked!).

> (I always assumed that the benefit of the final snapshot was not as much the reliable mirroring, but more that those are most debugged states)

This is also an important point. Just today, there were three reports of TL2023 breakage on the tex-live mailing lists, so we should probably skip 2023 for 23.05 at least.
