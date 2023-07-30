From: "koralowiec" <koralowiec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubectl-explore: init at 0.7.1
Date: Sun, 30 Jul 2023 17:55:11 +0000
Message-ID: <246227.c1657230625@nixpkgs.nixlore.dev>
In-Reply-To: <246227@nixpkgs.nixlore.dev>
References: <246227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246227#issuecomment-1657230625
X-GitHub-Login: koralowiec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I tried to run `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` from the "Things done", I got the error during "running tests" phase:

![image](https://github.com/NixOS/nixpkgs/assets/36413794/2f6a754b-c4fe-4e3f-9169-2c59d700429f)

I was getting the same error on my machine (when I was testing build with `nix-build -E 'with import <nixpkgs> { }; callPackage ./default.nix { }'`). But I fixed that by adding my user to `trusted-users` in `/etc/nix/nix.conf` (through `nix.settings.trusted-users` in `/etc/nixos/configuration.nix`)

Should I be worried about the error?
