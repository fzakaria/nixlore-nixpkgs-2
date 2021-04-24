From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zookeeper: 3.6.2 -> 3.6.3
Date: Sat, 24 Apr 2021 10:47:03 +0000
Message-ID: <120511.c826073615@nixpkgs.nixlore.dev>
In-Reply-To: <120511@nixpkgs.nixlore.dev>
References: <120511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120511#issuecomment-826073615
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120511` at 10241523 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- perl530Packages.NetZooKeeper
- perl532Packages.NetZooKeeper
- zkfuse
- zookeeper
- zookeeper_mt

  3 suggestions:

- warning: unused-argument

Unused argument: `runtimeShell`.
Near pkgs/servers/zookeeper/default.nix:1:61:
```
  |
1 | { lib, stdenv, fetchurl, jre, makeWrapper, bash, coreutils, runtimeShell }:
  |                                                             ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/zookeeper/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

pkg-config is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/libraries/zookeeper_mt/default.nix:27:3:
```
   |
27 |   buildInputs = [
   |   ^
```
--------

Result of `nixpkgs-review pr 120511` at 8495758f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- perl530Packages.NetZooKeeper
- perl532Packages.NetZooKeeper
- zkfuse
- zookeeper
- zookeeper_mt
