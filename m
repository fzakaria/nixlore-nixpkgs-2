From: "centromere" <centromere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/setup.sh: fix parallel make
Date: Mon, 01 Aug 2022 22:00:59 +0000
Message-ID: <174473.c1201767018@nixpkgs.nixlore.dev>
In-Reply-To: <174473@nixpkgs.nixlore.dev>
References: <174473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174473#issuecomment-1201767018
X-GitHub-Login: centromere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay. What do y'all think of this plan?
1. Add an integer `nix.conf` setting named `core-limit`.
2. [Inject `NIX_CORE_LIMIT` in to the build environment](https://github.com/NixOS/nix/blob/e9178d7d4a9d3f689f911440fa71f135e55b570b/src/libstore/build/local-derivation-goal.cc#L1071):
```cpp
env["NIX_CORE_LIMIT"] = (format("%d") % settings.coreLimit).str();
```
3. Rework `stdenv` as follows:
```shell
NIX_CORE_LIMIT="${NIX_CORE_LIMIT:-$NIX_BUILD_CORES}"
export NIX_CORE_LIMIT

local flagsArray=(
    ${enableParallelBuilding:+-j${NIX_BUILD_CORES}}
...
)

if ((NIX_CORE_LIMIT > 0)); then
    flagsArray+=("-l${NIX_CORE_LIMIT}")
fi
```
