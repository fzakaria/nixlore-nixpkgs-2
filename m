From: "toraritte" <toraritte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: links from manuals to source code
Date: Mon, 08 Aug 2022 22:39:26 +0000
Message-ID: <184982.c1208690770@nixpkgs.nixlore.dev>
In-Reply-To: <184982@nixpkgs.nixlore.dev>
References: <184982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184982#issuecomment-1208690770
X-GitHub-Login: toraritte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 for linking source

I do agree with @roberth that

1. linking to source in lieu of maintaining proper docs should be a no go
  \- except if it used to add entries incrementally as [@asymmetric suggested](https://github.com/NixOS/nix/pull/6564) and/or if the design choice for a documentation system is to always link (e.g., see [`map`](https://hackage.haskell.org/package/base-4.17.0.0/docs/Prelude.html#v:map) in the Haskell docs) 

1. it is an extra layer of complexity to implement and maintain
  (probably; how does the Haskell community do it?)
 
1. learning the skills to navigate code bases is an invaluable skill

However, linking to source respects the time and effort one deems to put in to improve the docs, because right now, one not only has to find the code relevant to the functionality they are looking for, but also to find the code to the documentation itself. If that person is not a regular in the code base, a week is enough to forget everything, and next time they might just skip the hassle (or, they simply can't afford to spend time on it).

Cases in point from personal experience: [`patchShebangs`](https://discourse.nixos.org/t/what-is-the-patchshebangs-command-in-nix-build-expressions/12656) and [`builtins.fetchGit`](https://gist.github.com/toraritte/ee35da9aadca4c4cf18b39d864cd5f8a) - never regretted putting in the time, but even though the latter was written 2 weeks ago, I would probably have to redo the whole research if I had to verify something. 

As mentioned above, the Haskell community opted for including the link to source as a design choice. It's another non-trivial code base, and if there is a function that is not documented, the source would be linked, and one could jump in to remedy that. (A system like that would also have a side effect that any new functionality would appear in the docs as a stub, immediately drawing attention if it is undocumented.)
