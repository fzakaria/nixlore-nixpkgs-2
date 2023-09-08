From: "cyber-murmel" <cyber-murmel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `pkgsCross.aarch64-multiplatform.klipper` fails when cross compiling on x86_64
Date: Fri, 08 Sep 2023 11:37:08 +0000
Message-ID: <253914.c1711528645@nixpkgs.nixlore.dev>
In-Reply-To: <253914@nixpkgs.nixlore.dev>
References: <253914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253914#issuecomment-1711528645
X-GitHub-Login: cyber-murmel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That fixed it!

I'm actually working on an RPi image.

```nix
  # cross compile
  nixpkgs.crossSystem = lib.systems.elaborate lib.systems.examples.aarch64-multiplatform;
  ...
  # fix klipper for cross compilation
  services.klipper = {
    ...
    package = pkgs.klipper.overrideAttrs(old: {
      postPatch = old.postPatch + ''
      substituteInPlace ./chelper/__init__.py \
        --replace "GCC_CMD = \"gcc\"" "GCC_CMD = \"${pkgs.stdenv.cc.targetPrefix}gcc\""
      '';
    });
  };
```
