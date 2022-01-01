From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild dry-build` with flakes enabled required root
Date: Sat, 01 Jan 2022 21:46:02 +0000
Message-ID: <152641.c1003623141@nixpkgs.nixlore.dev>
In-Reply-To: <152641@nixpkgs.nixlore.dev>
References: <152641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152641#issuecomment-1003623141
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be because you don't have edit access to your flake directory, and since it looks like nix needs to update your lockfile. There an issue in nix arguing to not let nix update lock files implicitly like that. But currently you kind of need edit access to your flake to be able to evaluate it if the lock file needs updating.
You could try recreating the lock file with sudo, so that nix doesn't need to update it.
