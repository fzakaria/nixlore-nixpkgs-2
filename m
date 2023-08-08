From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: split tex output for use with texlive.combine
Date: Tue, 08 Aug 2023 10:43:50 +0000
Message-ID: <247359.c1669375247@nixpkgs.nixlore.dev>
In-Reply-To: <247359@nixpkgs.nixlore.dev>
References: <247359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247359#issuecomment-1669375247
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. `nix-shell -p 'texlive.combine { inherit (texlive) scheme-small; inherit R; }'`
> 2. Steps to reproduce in [R's Sweave.sty not accessible to texlive #21952](https://github.com/NixOS/nixpkgs/issues/21952)

You also need to include R itself, i.e.
```
nix-shell -p R 'texlive.combine { inherit (texlive) scheme-small; inherit R; }'
```
The `inherit R;` only combines the tex packages.
