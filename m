From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger2beancount: 2.1 -> 2.5
Date: Tue, 16 Feb 2021 03:48:47 +0000
Message-ID: <113255.c779562630@nixpkgs.nixlore.dev>
In-Reply-To: <113255@nixpkgs.nixlore.dev>
References: <113255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113255#issuecomment-779562630
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113255` at e0fedb74 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- ledger <https://gist.github.com/9b94e184121a3464e656e3300030d89f>
- ledger-autosync <https://gist.github.com/3884c96434d7348266b8acba090dbecd>

  1 package built:

- ledger2beancount <https://gist.github.com/609bf94e067256bdda828615a4c08452>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/text/ledger2beancount/default.nix:41:3:
```
   |
41 |   installPhase = ''
   |   ^
```
