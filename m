From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terragrunt: 0.28.6 -> 0.28.7
Date: Thu, 18 Feb 2021 21:36:38 +0000
Message-ID: <113648.c781650690@nixpkgs.nixlore.dev>
In-Reply-To: <113648@nixpkgs.nixlore.dev>
References: <113648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113648#issuecomment-781650690
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113648` at 2dae1318 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- terragrunt <https://gist.github.com/f11002826ae9b7cf96169e3c66d559bc>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/applications/networking/cluster/terragrunt/default.nix:18:3:
```
   |
18 |   buildFlagsArray = [
   |   ^
```
