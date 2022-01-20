From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake.nix: expose forAllSystems
Date: Thu, 20 Jan 2022 17:21:04 +0000
Message-ID: <155709.c1017738576@nixpkgs.nixlore.dev>
In-Reply-To: <155709@nixpkgs.nixlore.dev>
References: <155709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155709#issuecomment-1017738576
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> e.g. packages.x86_64-linux must be an attribute set of derivations built for the x86_64-linux platform

Yes, this is good.

On the `nix run` page, the meaning of `system` could be more explicit. https://nixos.org/manual/nix/stable/command-ref/new-cli/nix3-run.html#flake-output-attributes

> In the future such tools could add new attributes to support cross-packages, but that doesn't change the flake format.

I don't think cross-packages are special enough to warrant separate attributes. I'd rather pass the build platform as an input. I guess I could already do that by having a flake that just exposes a system string representing where to build, and have all my flakes depend on that and use `inputs.dep.inputs.buildSystem.follows = "github:hercules-ci/systems/x86_64-linux"` and then in my flake I can use `inputs.dep.packages.riscv-linux.foo` the same whether I configured `dep` to compile natively on `riscv` or cross via `follows`. Having a repo with branches for each `system` string is a bit cumbersome though. An easier method of injecting `buildSystem` would be nice. Reusing `follows` is already nice.
