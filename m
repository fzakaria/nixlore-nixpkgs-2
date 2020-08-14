From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: fix build on Darwin
Date: Fri, 14 Aug 2020 16:30:08 +0000
Message-ID: <95364.c674156860@nixpkgs.nixlore.dev>
In-Reply-To: <95364@nixpkgs.nixlore.dev>
References: <95364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95364#issuecomment-674156860
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siriobalmelli libluv is *almost* broken ever since Luarocks 3.3.1. See:

- https://github.com/luarocks/luarocks/issues/1155
- https://github.com/NixOS/nixpkgs/issues/79870

The best attempt to fix this was https://github.com/NixOS/nixpkgs/pull/80528 but it got stale. Bottom lines: https://github.com/NixOS/nixpkgs/pull/80528#issuecomment-593107358 & https://github.com/NixOS/nixpkgs/pull/80528#issuecomment-633421306 & https://github.com/NixOS/nixpkgs/pull/80528#issuecomment-590366291.

I'm sorry to hear that Neovim is now broken on Darwin, but I'm not sure what can be done. I think the best way to go is to help Luarocks play better with cmake based rocks builds, as @teto said in https://github.com/NixOS/nixpkgs/pull/80528#issuecomment-590366291 .
