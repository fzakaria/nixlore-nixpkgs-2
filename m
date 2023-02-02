From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.rising: disable broken test on aarch64-linux
Date: Thu, 02 Feb 2023 22:18:18 +0000
Message-ID: <214032.c1414449567@nixpkgs.nixlore.dev>
In-Reply-To: <214032@nixpkgs.nixlore.dev>
References: <214032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214032#issuecomment-1414449567
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or we can just apply
> 
> ```nix
>   disabledTests = lib.optionals (stdenv.isLinux && stdenv.isAarch64) [
>     "test_progressive_resize_integration"
>   ];
> ```
> 
> The other 178 tests pass for me on my aarch64-linux machine.

Sure, I've done that (indeed it seems to be a pytorch DataLoader issue rather than anything specific to the package/test).
