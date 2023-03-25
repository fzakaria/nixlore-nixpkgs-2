From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim-unwrapped: add darwin.Security build input
Date: Sat, 25 Mar 2023 07:59:05 +0000
Message-ID: <222243.c1483757723@nixpkgs.nixlore.dev>
In-Reply-To: <222243@nixpkgs.nixlore.dev>
References: <222243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222243#issuecomment-1483757723
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The way to propagate the dependency would be with _makeWapper_ and _LD_LIBRARY_PATH_, I think this is fine for Darwin.
> 
> https://github.com/NixOS/nixpkgs/blob/31254120db53fe07d9f1f05fa8ff41af8feaac03/pkgs/development/compilers/nim/default.nix#L271

I'll try it. Is it some special quirk of `nim` to handle `LD_LIBRARY_PATH` as linker library search path? I would expect it to be a form of `-L` option (or worst case `DYLD_LIBRARY_PATH` on darwin if it relies on `dlopen()` equivalent).
