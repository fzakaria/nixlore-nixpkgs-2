From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python3Packages.debugpy build error under aarch64-darwin
Date: Sat, 13 Aug 2022 11:28:15 +0000
Message-ID: <185289.c1214141721@nixpkgs.nixlore.dev>
In-Reply-To: <185289@nixpkgs.nixlore.dev>
References: <185289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185289#issuecomment-1214141721
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, you are linking x86_64 builds and those are indeed working, but I'm referring to aarch64_darwin.

Oh oops! Yeah I only have an x86_64 mac to test on and Hydra uses a separate branch and jobset for aarch64: https://hydra.nixos.org/jobset/nixpkgs/nixpkgs-unstable-aarch64-darwin.

It looks like the failure started happening in the upgrade from 1.5.1 -> 1.6.0. I'm assuming something broke upstream? They don't officially support aarch64 platforms, the only reason why it works is because we remove the precompiled binaries and build them from source. I'm not exactly sure why aarch64-linux would be ok though, and not darwin.

Does the package build if you try nixpkgs commit `5f6a4fb8a7974aacdacb0a11566b3a35376cca49` (the commit before v1.6.0)?
```
nix-build https://github.com/NixOS/nixpkgs/archive/5f6a4fb8a7974aacdacb0a11566b3a35376cca49.tar.gz -A python3Packages.debugpy --check
```
