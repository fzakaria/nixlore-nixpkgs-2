From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] acme-sh: fix missing runtime dependencies
Date: Fri, 30 Apr 2021 21:40:05 +0000
Message-ID: <121322.c830415652@nixpkgs.nixlore.dev>
In-Reply-To: <121322@nixpkgs.nixlore.dev>
References: <121322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121322#issuecomment-830415652
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121322` at 98279ddd run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- acme-sh

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/admin/acme.sh/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/tools/admin/acme.sh/default.nix:37:5:
```
   |
37 |     license = licenses.gpl3;
   |     ^
```
