From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: Fix overriding + `overrideAttrs`
Date: Fri, 20 Aug 2021 06:06:07 +0000
Message-ID: <134463.c902454843@nixpkgs.nixlore.dev>
In-Reply-To: <134463@nixpkgs.nixlore.dev>
References: <134463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134463#issuecomment-902454843
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I think this is happening because `__bootPackages` and `__hatPackages` are added to each stdenv stage using `//`. 

https://github.com/NixOS/nixpkgs/blob/abeef13d12fbc2eecc75c1138bdcc0b9ad22b32d/pkgs/stdenv/booter.nix#L92-L96

So if stdenv is overridden, these extra attributes are discarded.
