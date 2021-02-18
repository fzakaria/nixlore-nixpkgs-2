From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chisel: 1.7.4 -> 1.7.6
Date: Thu, 18 Feb 2021 22:45:27 +0000
Message-ID: <113650.c781684972@nixpkgs.nixlore.dev>
In-Reply-To: <113650@nixpkgs.nixlore.dev>
References: <113650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113650#issuecomment-781684972
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113650` at 49c36013 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- chisel <https://gist.github.com/fff00f2a6eb20b203f8b535ffe2f3d09>

  2 suggestions:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/tools/networking/chisel/default.nix:20:3:
```
   |
20 |   buildFlagsArray = [ "-ldflags=-s -w -X github.com/jpillora/chisel/share.BuildVersion=${version}" ];
   |   ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/tools/networking/chisel/default.nix:4:3:
```
  |
4 | , stdenv
  |   ^
```
