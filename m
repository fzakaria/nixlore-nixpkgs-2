From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch fails when targeting aarch64 from x86 machines
Date: Thu, 15 May 2025 08:08:21 +0000
Message-ID: <177873.c2882954290@nixpkgs.nixlore.dev>
In-Reply-To: <177873@nixpkgs.nixlore.dev>
References: <177873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177873#issuecomment-2882954290
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably make `--fast` the default behavior.

Building the new Nix first might have made more sense in the early days, but for the past decade or so, Nixpkgs has required a lenient minimum version, so there shouldn't be a need to update Nix *before* building and switching, unless the configuration expression was already updated to use new features.
It doesn't even truly work for the store layer / daemon when using `nixos-rebuild build` without `sudo`, nor does it work for remote builders, and it's unaware of the deployer host type (this issue).

I can see some utility in having a `--use-new-nix` flag to make that easier to run with a new Nix on the local machine for the local machine, but it'd be rare to have to use it.

Alternatively, we could make the NixOS configuration system aware of the deployer host type, generalizing [this](https://github.com/NixOS/nixpkgs/pull/370444/files#r2033818230), so that `nixos-rebuild` can build a Nix that fits the platform where `nixos-rebuild` is run, but it'd still be a weird default behavior, as I just described.
