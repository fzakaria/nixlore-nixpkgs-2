From: "peacememories" <peacememories@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trying to cross-compile with buildRustPackage from macOS fails.
Date: Sun, 20 Aug 2023 16:15:22 +0000
Message-ID: <249679.c1685322193@nixpkgs.nixlore.dev>
In-Reply-To: <249679@nixpkgs.nixlore.dev>
References: <249679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249679#issuecomment-1685322193
X-GitHub-Login: peacememories
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've since simplified my problems with `buildRustPackage` to the following:

* `nix-build pkgsCross.gnu64.buildPackages.rustc`

    Fails with `unknown option: --version-script` [full error log](https://gist.github.com/peacememories/f3fd880c5e28a5aa41bb3027cdec196b#file-c8csl1lii5ynj07c2wl9h06wwxi626rz-x86_64-unknown-linux-gnu-rustc-1-69-0-log)

* `nix-build pkgsCross.musl64.buildPackages.rustc`

    Fails with `couldn't find libc.a in musl libdir: /nix/store/hg3vg4b2r1zgfcilx9l3q0gwi5cpcl3y-libSystem-11.0.0/lib'` [full error log](https://gist.github.com/peacememories/f3fd880c5e28a5aa41bb3027cdec196b#file-35qkha4ckqd3h4kl3dd1rn264l9wa30m-x86_64-unknown-linux-musl-rustc-1-69-0-log)

These are the same errors that I get while trying to build my rust package
