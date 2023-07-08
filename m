From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codesign_allocate: use absolute path
Date: Sat, 08 Jul 2023 07:30:30 +0000
Message-ID: <238323.c1626896031@nixpkgs.nixlore.dev>
In-Reply-To: <238323@nixpkgs.nixlore.dev>
References: <238323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238323#issuecomment-1626896031
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the changes in https://github.com/NixOS/nixpkgs/pull/240433 broke cross-compilation from `x86_64-darwin` to `aarch64-darwin`:
```
$ nix build .#legacyPackages.x86_64-darwin.pkgsCross.aarch64-darwin.hello
error: assertion '((binutils-unwrapped).targetPrefix == (cctools).targetPrefix)' failed

at /nix/store/3x2d8jqa63skr78pmnfjfyksi464lh3i-source/pkgs/os-specific/darwin/binutils/default.nix:5:1:

     4| # with the same targetPrefix.
     5| assert binutils-unwrapped.targetPrefix == cctools.targetPrefix;
     | ^
     6|
```

Not that I need this, but this was one of the sanity checks for this MR.
