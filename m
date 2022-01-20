From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake.nix: expose forAllSystems
Date: Thu, 20 Jan 2022 16:58:58 +0000
Message-ID: <155709.c1017716280@nixpkgs.nixlore.dev>
In-Reply-To: <155709@nixpkgs.nixlore.dev>
References: <155709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155709#issuecomment-1017716280
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I this documented somewhere? Is system in defaultPackage.${system} the runtime aka "host" system?

It's documented in the sense that it's not part of the flake spec (see https://nixos.org/manual/nix/stable/command-ref/new-cli/nix3-flake.html). Output attributes like `defaultPackage.${system}` are defined by the tools that use them, like `nix run` (see https://nixos.org/manual/nix/unstable/command-ref/new-cli/nix3-run.html#flake-output-attributes). In the future such tools could add new attributes to support cross-packages, but that doesn't change the flake format.
