From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin-unlimited: 1.9.1.1 -> 1.9.2.0
Date: Sat, 22 May 2021 09:37:44 +0000
Message-ID: <123992.c846382597@nixpkgs.nixlore.dev>
In-Reply-To: <123992@nixpkgs.nixlore.dev>
References: <123992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123992#issuecomment-846382597
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123992` at 5f968a93 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- bitcoind-unlimited

  1 package built successfully:

- bitcoin-unlimited

  2 suggestions:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/applications/blockchains/bitcoin-unlimited.nix:9:3:
```
  |
9 |   name = "bitcoin" + (toString (optional (!withGui) "d")) + "-unlimited-" + version;
  |   ^
```
Near pkgs/applications/blockchains/bitcoin-unlimited.nix:10:3:
```
   |
10 |   version = "1.9.2.0";
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

util-linux is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/blockchains/bitcoin-unlimited.nix:21:3:
```
   |
21 |   buildInputs = [ openssl db48 boost zlib
   |   ^
```
