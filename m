From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Introduce `types.orderOf`
Date: Mon, 14 Sep 2020 22:24:53 +0000
Message-ID: <97392.c692345772@nixpkgs.nixlore.dev>
In-Reply-To: <97392@nixpkgs.nixlore.dev>
References: <97392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97392#issuecomment-692345772
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ignoring backwards compatibility, this could be used for:
- The `fileSystems` option (see https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/tasks/filesystems.nix#L13)
- The `activationScripts` option (see https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/activation/activation-script.nix#L85-L90), currently uses [`lib/strings-with-deps.nix`](https://github.com/NixOS/nixpkgs/blob/master/lib/strings-with-deps.nix), which only supports specifying predecessors, no successors. Could also be used for home-manager's activation scripts: https://github.com/nix-community/home-manager/blob/master/modules/home-environment.nix#L311-L320
- Anywhere where you want to have an ordered list. This is a good replacement for `types.listOf` in such a case, because `types.listOf` doesn't let you override entries, while this type does. Example in home-manager: https://github.com/nix-community/home-manager/blob/master/modules/programs/ssh.nix#L414-L428. This type is the start of my efforts to deprecate `listOf` actually :)
