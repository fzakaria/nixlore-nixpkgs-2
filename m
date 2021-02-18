From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegraf: 1.17.2 -> 1.17.3
Date: Thu, 18 Feb 2021 17:22:20 +0000
Message-ID: <113613.c781505256@nixpkgs.nixlore.dev>
In-Reply-To: <113613@nixpkgs.nixlore.dev>
References: <113613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113613#issuecomment-781505256
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113613` at cdf4905c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- telegraf <https://gist.github.com/142eebe3b070d5eac5b11a6bb9945dbd>

  2 suggestions:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/servers/monitoring/telegraf/default.nix:20:3:
```
   |
20 |   buildFlagsArray = [ ''-ldflags=
   |   ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/servers/monitoring/telegraf/default.nix:1:52:
```
  |
1 | { lib, buildGoModule, fetchFromGitHub, nixosTests, fetchpatch }:
  |                                                    ^
```
