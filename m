From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introduce `dockerTools.buildNixShellImage`
Date: Mon, 03 Oct 2022 23:22:43 +0000
Message-ID: <172736.c1266190289@nixpkgs.nixlore.dev>
In-Reply-To: <172736@nixpkgs.nixlore.dev>
References: <172736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172736#issuecomment-1266190289
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done some updates to this PR:
- Rebased on top of master and fixed merge conflicts
- Renamed the function to `buildNixShellImage`, because it's really a `nix-shell` environment at its core, not `nix-build`
- Added the option to customize the home directory using `homeDirectory`, defaulting to `/build` (and got rid of [the awkward `nix-build` default](https://github.com/NixOS/nix/issues/6379))
- Added tests for `homeDirectory` and being able to build derivations using `buildDerivation`

This should address all review comments and make this PR mergeable
