From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ledger2beancount: 2.1 -> 2.5
Date: Tue, 16 Feb 2021 03:48:43 +0000
Message-ID: <113255.c779562611@nixpkgs.nixlore.dev>
In-Reply-To: <113255@nixpkgs.nixlore.dev>
References: <113255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113255#issuecomment-779562611
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113255` at e0fedb74 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- ledger <https://gist.github.com/7f16c89bd3194dc8b3ff0e811c88f93a>
- ledger-autosync <https://gist.github.com/7de0771badb0c845f862bb2cae7e7c7a>

  1 package built:

- ledger2beancount <https://gist.github.com/132e751a3c65b890ff50d37edba3a285>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/text/ledger2beancount/default.nix:41:3:
```
   |
41 |   installPhase = ''
   |   ^
```
