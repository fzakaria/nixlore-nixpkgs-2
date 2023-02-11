From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: 6.26.10 -> 6.28.06
Date: Sat, 11 Feb 2023 01:06:52 +0000
Message-ID: <215187.c1426549265@nixpkgs.nixlore.dev>
In-Reply-To: <215187@nixpkgs.nixlore.dev>
References: <215187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215187#issuecomment-1426549265
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Off-topic:
> 
> I'm trying to build a nix shell for ROOT development (preferably w/ flake so that the inputs can be pinned more easily). While I know I can easily require the `buildInputs` of `root` to be available in my nix shell, I don't know an easy way to convert the nix build instructions (mainly `cmake` flags) to a script so that I can interactively compile ROOT OUTSIDE of the `/nix` store. Any suggestions on this (I can always manually copy the `cmake` flags, but it will be less consistent)?
> 
> (Note that I believe currently building stuff with flake requires the full working directory to be copied to the store, which is very expensive if we do frequent changes to the code base itself)

I think, this is exactly the "intended" use case for `nix-shell` and `nix develop`:
https://nixos.org/manual/nix/stable/command-ref/nix-shell.html
https://nixos.org/manual/nix/stable/command-ref/new-cli/nix3-develop.html
