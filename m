From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "Revert "python3: splice python within python3Packages.callPackage""
Date: Sat, 05 Aug 2023 11:10:11 +0000
Message-ID: <247245.c1666474877@nixpkgs.nixlore.dev>
In-Reply-To: <247245@nixpkgs.nixlore.dev>
References: <247245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247245#issuecomment-1666474877
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to build `pkgsCross.aarch64-multiplatform.python3Packages.cryptography` at this commit.

This PR is targeted at `staging` which is a jillion commits ahead of the [revert-which-it-reverts](https://github.com/NixOS/nixpkgs/pull/245475), which was targeted at `master`.  Obviously something in that jillion commits fixed [this](https://github.com/NixOS/nixpkgs/pull/245475#issuecomment-1652686302).  The jillion commits includes two version bumps of `python-cryptography`, a patch to `openssl`, and a bunch of other stuff.

Rather than try to bisect through all those commits on `staging` (each of which is a full `stdenv` rebuild), I'm just going to build everything at this commit overnight.

Building on:
- [ ] `x86_64-linux` workstation packageset
- [ ] `powerpc64le-linux` workstation packageset
- [ ] `aarch64-linux` laptop packageset (cross from `x86_64-linux`)
- [ ] `mips64el-linux` mixed `n32`/`64` router packageset (cross from `x86_64-linux`)

And:
- [ ] `pkgs.tests.cross.sanity`
