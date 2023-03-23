From: "TyberiusPrime" <TyberiusPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: multiple version support
Date: Thu, 23 Mar 2023 14:50:55 +0000
Message-ID: <222423.c1481335473@nixpkgs.nixlore.dev>
In-Reply-To: <222423@nixpkgs.nixlore.dev>
References: <222423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222423#issuecomment-1481335473
X-GitHub-Login: TyberiusPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having it in nixpkgs is somewhat orthogonal to my goal, of reproducing the exact state including the c ecosystem at a given date, and that requires a fixed nixpkgs.

(Though that goal is vexing me, since rpy2 and R have to have the same glibc).

I'm not opposed to have better R support in nixpkgs - at least one full set for the current bioconductor release would be nice. But I believe that having the date-versioned system in nixpkgs isn't quite right or even feasible: Nixpkgs typically offers only one version of anything, and you need to 'switch nixpkgs' for others. But there's bound to be at least one R package that needs different external library versions depending on it's own version.

> You can imagine hot swapping the .libPaths within a single R_42 session.
That... sounds like a method to introduce very subtle and hard to find bugs. I'm not sure you can even 'unload' R packages once library() has been called?

Also note that it's a massive set of derivations - just the plain nix files for cran + bioconductor + 10 dates are already 13 megabytes, so on par with the haskel package set in nixpkgs.
