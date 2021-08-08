From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meshcentral: 0.8.87 -> 0.8.98
Date: Sun, 08 Aug 2021 07:19:03 +0000
Message-ID: <133086.c894755220@nixpkgs.nixlore.dev>
In-Reply-To: <133086@nixpkgs.nixlore.dev>
References: <133086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133086#issuecomment-894755220
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133086` at a443496e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- meshcentral

  4 suggestions:

- warning: unused-argument

Unused argument: `jq`.
Near pkgs/tools/admin/meshcentral/default.nix:1:56:
```
  |
1 | { lib, fetchpatch, fetchzip, yarn2nix-moretea, nodejs, jq, dos2unix }:
  |                                                        ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/tools/admin/meshcentral/default.nix:1:8:
```
  |
1 | { lib, fetchpatch, fetchzip, yarn2nix-moretea, nodejs, jq, dos2unix }:
  |        ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

rsync is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix:294:7:
```
    |
294 |       buildInputs = [ yarn nodejs rsync ] ++ extraBuildInputs;
    |       ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

yarn is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix:294:7:
```
    |
294 |       buildInputs = [ yarn nodejs rsync ] ++ extraBuildInputs;
    |       ^
```
