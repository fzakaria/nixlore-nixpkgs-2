From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: bump cudaPackages_11 -> cudaPackages_12
Date: Fri, 24 Nov 2023 13:21:38 +0000
Message-ID: <222778.c1825670653@nixpkgs.nixlore.dev>
In-Reply-To: <222778@nixpkgs.nixlore.dev>
References: <222778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222778#issuecomment-1825670653
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This led me to maybe try CUDA with Nix, but it seems like we still do not have any CUDA 12 support, although Torch moved to CUDA 12.1 as the new default?

Hi! Note that `cudaPackages` is just the default we set, and you can override* it locally. That said, it's definitely the time we bumped the default version, we were just caught up with other stuff

*An example of how to override the default (do ping [matrix](https://matrix.to/#/%23nix%3Anixos.org?via=someonex.net&via=matrix.org&via=tchncs.de&via=snug.si) or [discourse](https://discourse.nixos.org/) for details if needed!):
```nix
import <nixpkgs> {
  config.allowUnfree = true;
  overlays = [
    (final: prev: { cudaPackages = final.cudaPackages_12; })
  ];
}`
