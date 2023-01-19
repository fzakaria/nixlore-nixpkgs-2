From: "TheSirC" <TheSirC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnum4 blocks package build on armv7 architectures
Date: Thu, 19 Jan 2023 11:45:43 +0000
Message-ID: <211120.c1396847738@nixpkgs.nixlore.dev>
In-Reply-To: <211120@nixpkgs.nixlore.dev>
References: <211120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211120#issuecomment-1396847738
X-GitHub-Login: TheSirC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> readlink -f $(nix-build -E 'with import <nixpkgs> { system = "armv7l-linux"; }; stdenv.__bootPackages.stdenv.__bootPackages.coreutils')

/nix/store/cvzil995dqk628n017d02s1zaa6fjh4i-bootstrap-tools

>
> readlink -f $(nix-build -E 'with import <nixpkgs> { }; stdenv.__bootPackages.stdenv.__bootPackages.coreutils')

/nix/store/cvzil995dqk628n017d02s1zaa6fjh4i-bootstrap-tools

> nix-instantiate --eval --expr builtins.currentSystem

"armv7l-linux"

> do both of these work
>
> ```
> $(nix-build -E 'with import <nixpkgs> { system = "armv7l-linux"; }; stdenv.__bootPackages.stdenv.__bootPackages.coreutils')/bin/sh
> 
> $(nix-build -E 'with import <nixpkgs> {  }; stdenv.__bootPackages.stdenv.__bootPackages.coreutils')/bin/sh
> ```
Yes but I am unsure of if it is because of my patches...
