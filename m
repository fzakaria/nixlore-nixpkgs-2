From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: callCabal2nix is broken on nixos-20.09
Date: Sat, 02 Jan 2021 18:34:04 +0000
Message-ID: <108246.c753513169@nixpkgs.nixlore.dev>
In-Reply-To: <108246@nixpkgs.nixlore.dev>
References: <108246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108246#issuecomment-753513169
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srk points out that `haskellSrc2nix` has `nativeBuildInputs = [ buildPackages.cabal2nix-unwrapped ];`. This seems  wrong and is likely responsible for this failure. Afterall, the `cabal2nix` wrapper on my machine looks like:
```bash
#! /nix/store/2jysm3dfsgby5sw5jgj43qjrb5v79ms9-bash-4.4-p23/bin/bash -e
export PATH='/nix/store/xhz3ybvfn5s1qiza4fijd2l05cfd6082-nix-2.3.9/bin:/nix/store/vgfsj965y0gv2z09v1yjay75m6ac94z4-nix-prefetch-scripts/bin'${PATH:+':'}$PATH
exec -a "$0" "/nix/store/pxzllfyy4qiblxv6dibfmpg34b7jdbi4-cabal2nix-2.15.5/bin/.cabal2nix-wrapped"  "$@"
```
Which appears to ensure that `nix-prefetch-url` is in `PATH`.
