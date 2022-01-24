From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pkgs.path: Avoid copying when used via flake
Date: Mon, 24 Jan 2022 20:44:44 +0000
Message-ID: <153594.c1020530593@nixpkgs.nixlore.dev>
In-Reply-To: <153594@nixpkgs.nixlore.dev>
References: <153594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153594#issuecomment-1020530593
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this makes nix-env produce a different evaluation result for a `nixpkgs` tree inside the Nix store compared to one outside of the Nix store, because the `nixos-install-tools` attribute will be different. That's an undesirable property IMHO (see https://github.com/NixOS/nixpkgs/pull/156527 and https://github.com/NixOS/nixpkgs/pull/156587). 

In general we should avoid the use of `isStorePath` on sources since they cause divergent evaluation results. Perhaps we should ensure that `builtins.isStorePath` is false for inputs to the evaluator, even when the inputs happen to be in the store.
