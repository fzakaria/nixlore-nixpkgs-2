From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zerotierone fails to build
Date: Wed, 21 Sep 2022 16:57:49 +0000
Message-ID: <192056.c1253982021@nixpkgs.nixlore.dev>
In-Reply-To: <192056@nixpkgs.nixlore.dev>
References: <192056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192056#issuecomment-1253982021
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this on the latest nixpkgs commit with a `x86_64-linux` system:
```shell
~ > NIXPKGS_ALLOW_UNFREE=1 nix build --impure -L "github:nixos/nixpkgs?rev=24f881299bf9e0eb74591f82a44629ca1eab471f#zerotierone.cargoDeps"
zerotierone> unpacking sources
zerotierone> unpacking source archive /nix/store/0ibhg7flgb8z669r4xan84flsvsiziq1-source/zeroidc
zerotierone> source root is zeroidc
zerotierone> patching sources
zerotierone> configuring
zerotierone> no configure script, doing nothing
zerotierone> building
zerotierone>     Updating git repository `https://github.com/glimberg/rust-jwt`
zerotierone> error: failed to sync
zerotierone> Caused by:
zerotierone>   failed to load pkg lockfile
zerotierone> Caused by:
zerotierone>   no matching package named `base64` found
zerotierone>   location searched: registry `crates-io`
zerotierone>   required by package `zeroidc v0.1.0 (/build/zeroidc)`
error: builder for '/nix/store/b5rmj2570i8f3qax0arx7b7k88h57vrc-zerotierone-1.10.1-vendor.tar.gz.drv' failed with exit code 101;
       last 10 log lines:
       >     Updating git repository `https://github.com/glimberg/rust-jwt`
       > error: failed to sync
       >
       > Caused by:
       >   failed to load pkg lockfile
       >
       > Caused by:
       >   no matching package named `base64` found
       >   location searched: registry `crates-io`
       >   required by package `zeroidc v0.1.0 (/build/zeroidc)`
       For full logs, run 'nix log /nix/store/b5rmj2570i8f3qax0arx7b7k88h57vrc-zerotierone-1.10.1-vendor.tar.gz.drv'.
```
