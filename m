From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/testing: Switch from black to pyflakes
Date: Sat, 08 May 2021 19:54:20 +0000
Message-ID: <122201.c835489848@nixpkgs.nixlore.dev>
In-Reply-To: <122201@nixpkgs.nixlore.dev>
References: <122201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122201#issuecomment-835489848
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
MYPREFIX=g NIXPKGS_ALLOW_INSECURE=1 NIXPKGS_ALLOW_UNFREE=1; nix-build --expr 'let pkgs = import ./. { config.allowUnfree = true; }; in pkgs.lib.mapAttrs (k: v: if pkgs.lib.strings.hasPrefix "'${MYPREFIX}'" k && v?driver then v.driver else null) pkgs.nixosTests'
[ ... ]
created 1250 symlinks in user environment
nix-build: src/libstore/build/local-derivation-goal.cc:2460: virtual void nix::LocalDerivationGoal::registerOutputs(): Assertion `newInfo.ca' failed.
[1]    133728 abort (core dumped)  nix-build --expr
```

Interestingly, this only happens some times. :confused:
