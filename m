From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome-dev: fix error on startup
Date: Fri, 30 Apr 2021 13:50:33 +0000
Message-ID: <121267.c830109214@nixpkgs.nixlore.dev>
In-Reply-To: <121267@nixpkgs.nixlore.dev>
References: <121267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121267#issuecomment-830109214
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121267` at c9d89c2f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- google-chrome
- google-chrome-beta
- google-chrome-dev

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/browsers/google-chrome/default.nix:102:3:
```
    |
102 |   installPhase = ''
    |   ^
```
