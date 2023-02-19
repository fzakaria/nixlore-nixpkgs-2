From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: Migrate all Rust packages to `importCargoLock`
Date: Sun, 19 Feb 2023 15:09:33 +0000
Message-ID: <217084.c1436013497@nixpkgs.nixlore.dev>
In-Reply-To: <217084@nixpkgs.nixlore.dev>
References: <217084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217084#issuecomment-1436013497
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not going to repeat the benefits of this change, overall this is a 👍 for me. I will just link a few related PRs

- #215629 is required for the treewide change, otherwise older lock files will fail to eval
- #215635 will ease the implementation of external tooling like [nix-update](https://github.com/Mic92/nix-update), which should (hopefully) make the transition rather painless. I am also going to work on `cargoLock` support for [nix-init](https://github.com/nix-community/nix-init).

> Cargo will introduce a change that will  break our FODs for packages that use Git dependencies.

Unrelated to this proposal, but we should probably backport this change to `importCargoLock`, as this is currently blocking updates of ruff and probably more packages in the future
