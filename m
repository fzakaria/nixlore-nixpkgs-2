From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/installer.nix: fix hydra eval
Date: Fri, 10 Mar 2023 06:44:51 +0000
Message-ID: <220308.c1463348393@nixpkgs.nixlore.dev>
In-Reply-To: <220308@nixpkgs.nixlore.dev>
References: <220308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220308#issuecomment-1463348393
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Was added in [3131daa](https://github.com/NixOS/nixpkgs/commit/3131daace1eed2b642ab56c5843fd2057fbbfde3) /cc @dezgeg

Yes but that's not at fault.  Everything was fine until four months ago.

The problem is that Hydra shouldn't even be attempting to eval this job on aarch64.

Unfortunately debugging the Hydra-related parts of nixpkgs basically requires setting up your own Hydra instance, since Hydra expects to have access to the Nix evaluator (rather than just the resulting derivations).
