From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.talloc does't build anymore
Date: Tue, 15 Dec 2020 15:24:02 +0000
Message-ID: <106953.c745363030@nixpkgs.nixlore.dev>
In-Reply-To: <106953@nixpkgs.nixlore.dev>
References: <106953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106953#issuecomment-745363030
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix-build '<nixpkgs>' -A pkgs.pkgsCross.armv7l-hf-multiplatform.talloc`

Hmm, this ends for me with:
```
building '/nix/store/i7v4qz7w0sf8wndkl0kdmk0q41md7i9b-waf-2.0.20-armv7l-unknown-linux-gnueabihf.drv'...
unpacking sources
unpacking source archive /nix/store/5691xvhcl1wjx727pxhx9wn77zsdgsca-source
source root is source
/nix/store/7k0xwqxh8jydgjl2dvpgizdbznnhh190-hook/nix-support/setup-hook: line 3: /nix/store/g87ql35k1rmkphi0m9ca7qpcp8vwgk4w-findutils-4.7.0-armv7l-unknown-linux-gnueabihf/bin/find: cannot execute binary file: Exec format error
builder for '/nix/store/i7v4qz7w0sf8wndkl0kdmk0q41md7i9b-waf-2.0.20-armv7l-unknown-linux-gnueabihf.drv' failed with exit code 126
cannot build derivation '/nix/store/hgm8hdrsfi3nwbll6rmp6i2p2a5ywl2h-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8sh91bvj5ydi9s91vyxh773v75vsyp4f-talloc-2.3.1-armv7l-unknown-linux-gnueabihf.drv': 1 dependencies couldn't be built
```
Should `all-packages.nix:136` be `buildPackages.findutils` instead of `findutils`? But that line has been there since 2016...
