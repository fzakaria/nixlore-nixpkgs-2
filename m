From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katago: 1.8.0 -> 1.8.1
Date: Mon, 15 Mar 2021 14:58:22 +0000
Message-ID: <116419.c799487926@nixpkgs.nixlore.dev>
In-Reply-To: <116419@nixpkgs.nixlore.dev>
References: <116419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116419#issuecomment-799487926
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116419` at a4915c57 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- katagoWithCuda

  2 packages built successfully:

- katago <https://gist.github.com/29a7620c0a2bfa390988eb7e7b8bdb48>
- katagoCPU <https://gist.github.com/e6ca7910c9506a06b53f1f020de2f1c2>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/games/katago/default.nix:98:3:
```
   |
98 |   installPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/games/katago/default.nix:9:3:
```
  |
9 | , fetchpatch
  |   ^
```
