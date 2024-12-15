From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails cross-build a flake
Date: Sun, 15 Dec 2024 05:27:17 +0000
Message-ID: <166499.c2543454843@nixpkgs.nixlore.dev>
In-Reply-To: <166499@nixpkgs.nixlore.dev>
References: <166499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166499#issuecomment-2543454843
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos-rebuild-ng` probably does not have the same issue (but it would be good that someone can test and confirm to me), because of a few different reasons:

- if `nixos-rebuild-ng` build fails for any reason we capture the failure and continue the execution (with a warning)
- ~~to build `nixos-rebuild-ng` for reexec, we completely ignore the target host~~ (Edit: we don't ignore anymore since #365592)
- `nixos-rebuild` only re-exec when enabled as a module (e.g.: `system.rebuild.enableNg`), so this wouldn't affect Darwin anyway

There is one case that this may still be an issue, and this would be if the user selects a Flake that is incompatible with the current system architecture, and the build works (e.g: it is already in Nix store) but the system can't run the resulting binary. I think this case is really unlikely to happen, but it may still be good to check the system architecture to be sure.
