From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: extra-utils/util-linux: not reproducible
Date: Thu, 17 Nov 2022 00:07:44 +0000
Message-ID: <201145.c1317850865@nixpkgs.nixlore.dev>
In-Reply-To: <201145@nixpkgs.nixlore.dev>
References: <201145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201145#issuecomment-1317850865
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I can reproduce this with the following commands:
```sh
nix-build --expr '(import ./nixos { system =  "x86_64-linux"; configuration=./nixos/modules/installer/cd-dvd/installation-cd-minimal.nix; }).config.system.build.toplevel'
extrautils=$(nix-store -q --requisites ./result|grep extra-utils)
nix-build --check --keep-failed "$(nix-store -q --deriver "$extrautils")"
```
I run the above on different commits and found that the following commit builds reproducibly:

    636051e3534 ("linux: avoid NO_HZ_FULL on i686-linux", 2022-11-02)

The first commit after it, which I detected as non-reproducible is:

    5bdb380ee7f ("tbls: 1.56.3 -> 1.56.4", 2022-10-26)

There is 2192 commits in between. For some of them, `extra-utils` is not available in the resulting closure, which would complicate bisection. I'll try to run it to see if it finds something interesting.
