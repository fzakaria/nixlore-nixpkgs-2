From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fly: 6.7.5 -> 7.0.0
Date: Thu, 18 Feb 2021 08:25:55 +0000
Message-ID: <113562.c781150411@nixpkgs.nixlore.dev>
In-Reply-To: <113562@nixpkgs.nixlore.dev>
References: <113562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113562#issuecomment-781150411
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113562` at 802d394f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- fly <https://gist.github.com/07e16e74a23587796d3ddfb10d97ae9c>

  2 suggestions:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/development/tools/continuous-integration/fly/default.nix:20:3:
```
   |
20 |   buildFlagsArray = ''
   |   ^
```
- warning: unused-argument

Unused argument: `writeText`.
Near pkgs/development/tools/continuous-integration/fly/default.nix:1:48:
```
  |
1 | { buildGoModule, fetchFromGitHub, stdenv, lib, writeText }:
  |                                                ^
```
