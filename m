From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.combine: avoid sorting on store paths (fix CA stability)
Date: Wed, 06 Oct 2021 07:40:58 +0000
Message-ID: <140619.c935667894@nixpkgs.nixlore.dev>
In-Reply-To: <140619@nixpkgs.nixlore.dev>
References: <140619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140619#issuecomment-935667894
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for looking into this. I've noticed you are exchanging order of `lib.sort` and `lib.unique`. I would assume that the original ordering produces a better evaluation performance. Did you look at that before implementing the change?

https://github.com/NixOS/nixpkgs/commit/85605c8a296bd54e9c12e1bd1c33bf1e100d40b7 and https://github.com/NixOS/nixpkgs/commit/ce84cc06bf3a6311c67e73b6675fc5c1317dec23 for some discussion on this

tl;dr The only thing that really matters here is using `builtins.foldl'` in the background, which `lib.unique` does, no matter what the order is.
