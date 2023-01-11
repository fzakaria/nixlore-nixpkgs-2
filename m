From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Treat any build/target host as non-local
Date: Wed, 11 Jan 2023 11:29:53 +0000
Message-ID: <148921.c1378610610@nixpkgs.nixlore.dev>
In-Reply-To: <148921@nixpkgs.nixlore.dev>
References: <148921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148921#issuecomment-1378610610
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What if we simply remove this block:

https://github.com/NixOS/nixpkgs/blob/fdee2bc6c8bd0ef05c60aa9bf54d978827b12843/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh#L151-L153

All it did before this PR, was to transform `--target-host target --build-host ""` to `--target-host target --build-host target` (`buildHost` was not empty by default, but contained `localhost`).  

This does not seem very useful and is also undocumented.

If the block is removed, an empty `buildHost`, either by leaving out `--build-host` or setting it to `""`, would result in a local build. 

In this case, the `--target-host` documentation should probably be updated to mention the `""` case:

> If --build-host is not explicitly specified, building will take place locally.
