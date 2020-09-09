From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/build: skip packages without meta
Date: Wed, 09 Sep 2020 13:09:09 +0000
Message-ID: <97514.c689551987@nixpkgs.nixlore.dev>
In-Reply-To: <97514@nixpkgs.nixlore.dev>
References: <97514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97514#issuecomment-689551987
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sikmir yes, you could add a check here after the `)`:

https://github.com/NixOS/nixpkgs/blob/793017e93ab42eb2a8e0b8a9897a64d6655617c9/maintainers/scripts/build.nix#L34-L38

something like `&& (includesDarwin pkg.meta.platforms)` (not sure how to implement `inlcudesDarwin`. there's probably a function somewhere in nixpkgs that can do that)
