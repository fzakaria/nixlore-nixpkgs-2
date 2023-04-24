From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake.nix: provide nixpkgs used to build nixos to modules
Date: Mon, 24 Apr 2023 22:08:40 +0000
Message-ID: <224471.c1520893261@nixpkgs.nixlore.dev>
In-Reply-To: <224471@nixpkgs.nixlore.dev>
References: <224471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224471#issuecomment-1520893261
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We already have `pkgs.path`, no?

I find the `pkgs` attribute being instantiated by a NixOS module conceptually ugly as well. I much prefer inversion of control by the way of dependency injection where I instantiate `pkgs` in `flake.nix` and then pass it as `nixpkgs.pkgs` option to `nixpkgs.lib.nixosSystem`. Another benefit is that it reduces the number of Nixpkgs instances created.

IMO the cleanest way would be having the module declare a `services.prometheus.nixpkgs-metric.sourceInfo` and then you would define it in `nixpkgs.lib.nixosSystem`.

Explicit `specialArgs` can be also fine if you do not mind a more ad-hoc solution. Though, as Robert points out, the module will no longer be portable.

More reasons I think this is undesirable:

- The module would receive different arguments based on whether it is evaluated in context of a flake or not. It would work just fine for the module developer using flakes but it would crash for a user who does not use them.
- The `inputs` argument would only contain `nixpkgs`, which would likely confuse users, expecting all inputs to be there.
