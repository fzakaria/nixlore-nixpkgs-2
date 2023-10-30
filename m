From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onagre: fix add dependencies and wrap binary
Date: Mon, 30 Oct 2023 11:23:17 +0000
Message-ID: <235072.c1784982918@nixpkgs.nixlore.dev>
In-Reply-To: <235072@nixpkgs.nixlore.dev>
References: <235072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235072#issuecomment-1784982918
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Result of `nixpkgs-review pr 235072` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> > 1 package built:
> 
> This still fails at runtime on my machine
> 
> ```shell
> Failed to parse theme:
> Failed to open config file
> Failing back to default theme
> thread 'main' panicked at 'Error in Surface::configure: invalid surface', /build/cargo-vendor-dir/wgpu-0.12.0/src/backend/direct.rs:214:9
> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
> ```
> 
> however, your expression here: `nix build github:a-kenji/dotfiles/update/onagre#nixosModules.home.onagre` works on my machine
> 
> ![image](https://user-images.githubusercontent.com/31008330/279034698-331adac0-40e0-4e9f-8690-df4201f5e6a1.png)

Yes, that is what I would expect, since I fixed the current version of onagre,
but your issue lies in the version of onagre itself and it's dependencies.

The out of tree version works because it does not use `buildRustPackage`, If I update the vendored dependencies of `Cargo.lock`, then I run into a well known bug of `buildRustPackage`, that is not yet fixed.
