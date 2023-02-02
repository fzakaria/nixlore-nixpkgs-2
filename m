From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] handbrake: 1.5.1 -> 1.6.1
Date: Thu, 02 Feb 2023 08:26:16 +0000
Message-ID: <212306.c1413328386@nixpkgs.nixlore.dev>
In-Reply-To: <212306@nixpkgs.nixlore.dev>
References: <212306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212306#issuecomment-1413328386
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree with Sandro here.
> 
> @uninsane svt-av1 was marked as broken 2 years ago, can you try if a new version fixed the issue on aarch64 and nixpkgs just forgot to set broken to false? I don't have aarch64 hardware, so i can't test.

Cross compiling svt-av1 for aarch64 works just fine.
```
❯ export NIXPKGS_ALLOW_BROKEN=1
❯ nix build nixos\#pkgsCross.aarch64-multiplatform.svt-av1 --impure --print-out-paths
/nix/store/n0kvp195xn02brcsbq7ga3y0cnavwbfh-svt-av1-aarch64-unknown-linux-gnu-1.4.1
```
It think that you can just remove this: 
https://github.com/NixOS/nixpkgs/blob/e1e1b192c1a5aab2960bf0a0bd53a2e8124fa18e/pkgs/tools/video/svt-av1/default.nix#L46
