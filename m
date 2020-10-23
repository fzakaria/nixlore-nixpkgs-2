From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghdl: fix llvm backend, add passthru.tests
Date: Fri, 23 Oct 2020 19:50:49 +0000
Message-ID: <101423.c715558021@nixpkgs.nixlore.dev>
In-Reply-To: <101423@nixpkgs.nixlore.dev>
References: <101423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101423#issuecomment-715558021
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Your `postInstall` hack won't be accepted in nixpkgs.

Awwww, i really found it unnerving that it was not working out-of-the box like ghdl-mcode and once logic gets more complex the llvm-backend is much faster.
But you are right, such projects deserve a shell.nix anyway.
How about a wrapper that checks whether ghdl-llvm is launched from a nix-shell and prints a hint to use nix-shell otherwise?

> That said, thanks a lot for catching that `zlib` should indeed be in `propagatedBuildInputs` and for writing a test! I cleaned up a bit (see my other comments) and pushed it to https://github.com/Lucus16/nixpkgs/tree/ghdl-llvm/pkgs/development/compilers/ghdl

Thanks, looks good and I'll cherry-pick your updates onto the PR, if it's ok for you.
