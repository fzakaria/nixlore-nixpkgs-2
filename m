From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.neovim.configure doesn't work
Date: Sun, 17 Oct 2021 19:30:30 +0000
Message-ID: <141982.c945181358@nixpkgs.nixlore.dev>
In-Reply-To: <141982@nixpkgs.nixlore.dev>
References: <141982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141982#issuecomment-945181358
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it means that nix wraps the neovim executable with some aguments such as the one you see `--cmd ...` , one of them should be a `-u /nix/store/...-init.vim` which does not appear on your wrapped neovim.
https://github.com/teto/nixpkgs/blob/50566e0235511afaae99ab1f762ab8314fa42a00/pkgs/applications/editors/neovim/wrapper.nix#L47
You are using neovim 0.4.4 so I assume you are on old nixpkgs. What if you switch to nixos-unstable ?
