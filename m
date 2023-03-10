From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/installer.nix: fix hydra eval
Date: Fri, 10 Mar 2023 21:53:19 +0000
Message-ID: <220308.c1464518741@nixpkgs.nixlore.dev>
In-Reply-To: <220308@nixpkgs.nixlore.dev>
References: <220308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220308#issuecomment-1464518741
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Was added in [3131daa](https://github.com/NixOS/nixpkgs/commit/3131daace1eed2b642ab56c5843fd2057fbbfde3) /cc @dezgeg
> 
> Yes but that's not at fault. Everything was fine until four months ago.

Aha. I wonder if it's related to addition of aarch64 to the CI. I see that `makeInstallerTest` has a `meta` attribute, and `nixos/tests/all-tests.nix` has `handleTestOn` to limit the tests down to a subset of architectures.

Otheriwse it should be fine to turn the test into no-op.
