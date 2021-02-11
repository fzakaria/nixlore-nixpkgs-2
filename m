From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: 2021-02-01T22-56-52Z -> 2021-02-11T08-23-43Z
Date: Thu, 11 Feb 2021 19:39:06 +0000
Message-ID: <112807.c777740714@nixpkgs.nixlore.dev>
In-Reply-To: <112807@nixpkgs.nixlore.dev>
References: <112807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112807#issuecomment-777740714
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112807` at cba96f92 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- minio <https://gist.github.com/19565a593d5d22c0f34a91d2338227a0>

  2 suggestions:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/servers/minio/default.nix:30:3:
```
   |
30 |   buildFlagsArray = [
   |   ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/servers/minio/default.nix:20:3:
```
   |
20 |   patchPhase = ''
   |   ^
```
