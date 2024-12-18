From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails cross-build a flake
Date: Wed, 18 Dec 2024 20:47:44 +0000
Message-ID: <166499.c2552239632@nixpkgs.nixlore.dev>
In-Reply-To: <166499@nixpkgs.nixlore.dev>
References: <166499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166499#issuecomment-2552239632
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is one case that this may still be an issue, and this would be if the user selects a Flake that is incompatible with the current system architecture, and the build works (e.g: it is already in Nix store) but the system can't run the resulting binary. I think this case is really unlikely to happen, but it may still be good to check the system architecture to be sure.

#366271 should fix this case. It is different from #166502 since we simply try to `exec` the new binary and capture the exception if it fails, but I think it is a simpler solution.

Technically in #366271 it means we will still run a `nixos-rebuild-ng` for a different architecture if the current system supports it (e.g.: via `boot.binfmt.emulatedSystems`), that may result in slower evaluation because we are using a Nix for another architecture. But I kind feel that this shouldn't be a big issue, and `--fast` will still work as expect.
