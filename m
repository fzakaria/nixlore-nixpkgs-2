From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-unwrapped: mv {$out,$python}/share/scan-view/*.py
Date: Sun, 18 Sep 2022 15:03:21 +0000
Message-ID: <191801.c1250327016@nixpkgs.nixlore.dev>
In-Reply-To: <191801@nixpkgs.nixlore.dev>
References: <191801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191801#issuecomment-1250327016
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OfBorg complains during ofborg-eval-lib-test
```
tar: nss-3.83/nss/tests: Cannot mkdir: No space left on device
```

Update:
Now it errors out in a different place during the second run (without modifying the expression).
```
    got new GC root '/build/nix-test/tests/gc-non-blocking/store/pgmlwswllaww81k7bdca7g5fx68fnjin-non-blocking'
    reading GC root from client: error: writing to file: Broken pipe
    1 store paths deleted, 0.00 MiB freed
    error: reading from file: Connection reset by peer
    + rm /build/nix-test/tests/gc-non-blocking/running
    + outPath=
    ++ onError
    ++ set +x
    gc-non-blocking.sh: test failed at:
      main in gc-non-blocking.sh:27
```

Maybe it's just because of too much loading?

`nixpkgs-review` does evaluation and
```
nix-build --arg pkgs "import ./. {}" ./lib/tests/release.nix
```
builds on my x86_64-linux machine.
