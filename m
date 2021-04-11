From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ccache: 4.2 -> 4.2.1
Date: Sun, 11 Apr 2021 19:06:06 +0000
Message-ID: <119176.c817356709@nixpkgs.nixlore.dev>
In-Reply-To: <119176@nixpkgs.nixlore.dev>
References: <119176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119176#issuecomment-817356709
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119176` at dbeee740 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- ccache
- ccacheStdenv

--------

Result of `nixpkgs-review pr 119176` at dbeee740 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- ccache
- ccacheStdenv
- ccacheWrapper

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/tools/misc/ccache/default.nix:48:3:
```
   |
48 |   checkPhase = ''
   |   ^
```
