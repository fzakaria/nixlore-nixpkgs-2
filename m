From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [21.05] hedgedoc: 1.8.2 -> 1.9.0, fixes CVE-2021-39175
Date: Sat, 25 Sep 2021 19:58:36 +0000
Message-ID: <139238.r763626476@nixpkgs.nixlore.dev>
In-Reply-To: <139238@nixpkgs.nixlore.dev>
References: <139238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139238#pullrequestreview-763626476
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to build your PR and it fails with
```
mak@build-worker-01:~/nixpkgs $ nix build -f . hedgedoc
hash mismatch in fixed-output derivation '/nix/store/2j7bifz3c5spf838gkxz6lhv3406rzjq-js-sequence-diagrams-bda0e49':
  wanted: sha256:0rl29jmhv7vhadzb6d08hi9g64227r9j10fh3d0lbgxinrib5gma
  got:    sha256:0d2zf62fmad760rg9hrkyhp03k5apms3fm0mf64yy8q6p3iw7jvw
cannot build derivation '/nix/store/rq2mnls3gdql1z2xlc8lwl8dgf2jccgf-js-sequence-diagrams.git.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qwwn2ip9w232is822vkz0gnblhaxwzrj-offline.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/716sxkd1gbbac8kzl0v0shn9csfn4a4z-HedgeDoc-modules-1.9.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rnyg66ir8py1lvih5p9xk7x8f3pcxqm8-HedgeDoc-1.9.0.drv': 1 dependencies couldn't be built
[38 built (1 failed), 907 copied (108.7 MiB), 91.7 MiB DL]
error: build of '/nix/store/rnyg66ir8py1lvih5p9xk7x8f3pcxqm8-HedgeDoc-1.9.0.drv' failed
mak@build-worker-01:~/nixpkgs $ nix-build /nix/store/zr0dr0cczfgbdyl3y08mipv90wz8xl52-js-sequence-diagrams-bda0e49.drv --check
these derivations will be built:
  /nix/store/zr0dr0cczfgbdyl3y08mipv90wz8xl52-js-sequence-diagrams-bda0e49.drv
error: some outputs of '/nix/store/zr0dr0cczfgbdyl3y08mipv90wz8xl52-js-sequence-diagrams-bda0e49.drv' are not valid, so checking is not possible
mak@build-worker-01:~/nixpkgs $ 
```
