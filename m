From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Re-add ghcjs
Date: Thu, 12 Aug 2021 19:44:35 +0000
Message-ID: <133271.c897919342@nixpkgs.nixlore.dev>
In-Reply-To: <133271@nixpkgs.nixlore.dev>
References: <133271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133271#issuecomment-897919342
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Status: I'm making progress getting it to build, but not done yet. Latest is https://github.com/falsifian/nixpkgs/commit/e433ce926a3c3c2ff663c52d412d71b0cf33c5e5.

* I updated ghcjs to use some newer package versions: https://github.com/falsifian/ghcjs/commit/4a3ae0f2c1314e40bf280301a8b0880e30745687. This seems to fix the version mismatch issues, except...
* There was a mismatch betwen the `ghc-boot` version used vs. expected, due to a change after the ghc 8.10.4 release. I worked around this by replacing `ArchAArch64` with `ArchARM64` everywhere in the ghcjs source, to be compatible with the older `ghc-boot`.
* A couple of manual tweaks: add `alex` as a stage0 dependency, and create (empty) `ghc/utils/unlit/fs.h`. Not sure why manual intervention was needed in either case.

Pinging @ElvishJerricco (maintainer) as FYI that I'm working on this.
