From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/testing: Switch from black to pyflakes
Date: Sat, 08 May 2021 20:39:20 +0000
Message-ID: <122201.c835503922@nixpkgs.nixlore.dev>
In-Reply-To: <122201@nixpkgs.nixlore.dev>
References: <122201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122201#issuecomment-835503922
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
MYPREFIX=h NIXPKGS_ALLOW_INSECURE=1 NIXPKGS_ALLOW_UNFREE=1; nix-build --expr 'let pkgs = import ./. { config.allowUnfree = true; }; in pkgs.lib.mapAttrs (k: v: if pkgs.lib.strings.hasPrefix "'${MYPREFIX}'" k && v?driver then v.driver else null) pkgs.nixosTests'
[ ... ]
building '/nix/store/wjzv7y5fx4gzifax7y1cpkb8inpf9l3w-httpd.conf.drv'...
nix-build: src/libstore/build/local-derivation-goal.cc:2460: virtual void nix::LocalDerivationGoal::registerOutputs(): Assertion `newInfo.ca' failed.
```

Needs also: https://github.com/xoe-labs/nixpkgs/commit/20274bb562a0845a92eb2f1c6a050760a6d04147

(same problem as "g" on my machine, I think anyone ho has a stable nix might be able to test)
