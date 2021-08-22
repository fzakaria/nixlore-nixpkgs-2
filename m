From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dogecoin: 1.14.3 -> 1.14.4
Date: Sun, 22 Aug 2021 04:22:29 +0000
Message-ID: <135126.c903211299@nixpkgs.nixlore.dev>
In-Reply-To: <135126@nixpkgs.nixlore.dev>
References: <135126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135126#issuecomment-903211299
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135126` at 477064c0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- dogecoin
- dogecoind

--------

Result of `nixpkgs-review pr 135126` at 477064c0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- dogecoin
- dogecoind

  2 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

util-linux is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/blockchains/dogecoin/default.nix:20:3:
```
   |
20 |   buildInputs = [ openssl db5 openssl util-linux
   |   ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/applications/blockchains/dogecoin/default.nix:9:3:
```
  |
9 |   name = "dogecoin" + (toString (optional (!withGui) "d")) + "-" + version;
  |   ^
```
Near pkgs/applications/blockchains/dogecoin/default.nix:10:3:
```
   |
10 |   version = "1.14.4";
   |   ^
```
