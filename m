From: "npavlinek" <npavlinek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.pam: fix build
Date: Wed, 28 Apr 2021 19:44:09 +0000
Message-ID: <121049.c828729502@nixpkgs.nixlore.dev>
In-Reply-To: <121049@nixpkgs.nixlore.dev>
References: <121049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121049#issuecomment-828729502
X-GitHub-Login: npavlinek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Where exactly did you run into this failure? 

On Linux while trying to build `haskellPackages.pam`.

> On Linux `pam` evaluates to `linux-pam`, so I'm guessing darwin?

`haskellPackages.pam` is marked as broken. If `allowBroken = yes` is used, the build fails because `pam` is set to `null` (line 189380 in `pkgs/development/haskell-modules/hackage-packages.nix`).

I guess the title of this PR is misleading...
