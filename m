From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: fail when `nixpkgs.config` is set with explicit `pkgs`, remove all `nixpkgs.config` usages in in-tree modules
Date: Sun, 01 Oct 2023 17:41:54 +0000
Message-ID: <257458.c1742149830@nixpkgs.nixlore.dev>
In-Reply-To: <257458@nixpkgs.nixlore.dev>
References: <257458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257458#issuecomment-1742149830
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mostly just personally disagree with the strict approach when not everyone necessarily has control over whether a possibly out-of-tree module has decided to set an option under config, though I guess you could `config = mkForce {}` to work around that? It just seems fragile, and the way the meaning and interpretation of the option changes contextually based on how `pkgs` is passed is awkward.

The reason it's broken though is because not all uses of `nixpkgs.config` have been removed here:
- https://github.com/NixOS/nixpkgs/blob/58aa6737113478177ad861c2ff20e10bc8ce12af/nixos/modules/hardware/all-firmware.nix#L72
- https://github.com/NixOS/nixpkgs/blob/58aa6737113478177ad861c2ff20e10bc8ce12af/nixos/modules/programs/firefox.nix#L240
- https://github.com/NixOS/nixpkgs/blob/58aa6737113478177ad861c2ff20e10bc8ce12af/nixos/modules/virtualisation/virtualbox-host.nix#L94

Presumably these need to be changed to use `pkgs.config`? I haven't done a thorough check but that might be all that's left outside of tests using it?
