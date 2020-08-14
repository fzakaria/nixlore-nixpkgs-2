From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: fix build on Darwin
Date: Fri, 14 Aug 2020 18:50:53 +0000
Message-ID: <95364.c674219675@nixpkgs.nixlore.dev>
In-Reply-To: <95364@nixpkgs.nixlore.dev>
References: <95364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95364#issuecomment-674219675
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @siriobalmelli libluv is _almost_ broken ever since Luarocks 3.3.1. See:
> 
>     * [luarocks/luarocks#1155](https://github.com/luarocks/luarocks/issues/1155)
> 
>     * #79870
> 
> 
> The best attempt to fix this was #80528 but it got stale. Bottom lines: [#80528 (comment)](https://github.com/NixOS/nixpkgs/pull/80528#issuecomment-593107358) & [#80528 (comment)](https://github.com/NixOS/nixpkgs/pull/80528#issuecomment-633421306) & [#80528 (comment)](https://github.com/NixOS/nixpkgs/pull/80528#issuecomment-590366291).
> 
> I'm sorry to hear that Neovim is now broken on Darwin, but I'm not sure what can be done. I think the best way to go is to help Luarocks play better with cmake based rocks builds, as @teto said in [#80528 (comment)](https://github.com/NixOS/nixpkgs/pull/80528#issuecomment-590366291) .

Wow, I see you and @thefloweringash already spent quite a bit of effort trying to get this fixed ... but I'm also seeing the upstream issue https://github.com/luarocks/luarocks/issues/1160 is still open 😮 

From my understanding, we can avoid immediate breakage with this PR by referencing libluv.1.30.0.dylib directly, instead of libluv.dylib which has this flaky symlink issue ... while upstream Lua gets their house in order.
