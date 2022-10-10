From: "justsomehumanbeing" <justsomehumanbeing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimHugeX behaves differently in nix-shell than if declared in configuration.nix
Date: Mon, 10 Oct 2022 21:00:50 +0000
Message-ID: <195291.c1273815484@nixpkgs.nixlore.dev>
In-Reply-To: <195291@nixpkgs.nixlore.dev>
References: <195291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195291#issuecomment-1273815484
X-GitHub-Login: justsomehumanbeing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the cause of the problem:

the package `pkgs.vim` was installed in a previous generation of my system and still in the nix-store.
This package has no clipboard support.
I suspect that when evoking `vim` the package `pkgs.vim` was called instead of `pkgs.vimHugeX` despite not being declared.

After removing old generations and calling the garbage collection the package was purged from the nix-store.
Now `vim` starts the declared package `pkgs.vimHugeX`.

I will close this issue as I could resolve my problem.
However I hope that the issue of undeclared packages being opened instead of the declared ones will be adressed.
