From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libreoffice fails to build on nixos-unstable
Date: Thu, 03 Nov 2022 22:53:56 +0000
Message-ID: <199314.c1302766558@nixpkgs.nixlore.dev>
In-Reply-To: <199314@nixpkgs.nixlore.dev>
References: <199314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199314#issuecomment-1302766558
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a temporary workaround, you can use `libreoffice-fresh` which builds fine.

The problem seems to come from the recent update to poppler 22.09.0 in https://github.com/NixOS/nixpkgs/commit/ca9eb8eee37736e4ae2d493136597e1edb3f813d, which contains [this commit](https://github.com/freedesktop/poppler/commit/c9c5eb782a8820f328dc32bcaf74d7f0b2cb6d7a) which changes the API for [`GfxState::getLineDash`](https://github.com/freedesktop/poppler/blob/a5952ab70716a2d4f792a943c2dcf3068f1d6885/poppler/GfxState.h#L1506).
