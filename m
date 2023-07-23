From: "mode89" <mode89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install fails if /mnt is not empty
Date: Sun, 23 Jul 2023 02:00:25 +0000
Message-ID: <244643.c1646722651@nixpkgs.nixlore.dev>
In-Reply-To: <244643@nixpkgs.nixlore.dev>
References: <244643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244643#issuecomment-1646722651
X-GitHub-Login: mode89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @rnhmjoj :)

> The installer should not be removing files it didn't create in the first place: there's a potential for disaster doing this.

Oh, I see.

I have a partition mounted on `/mn/mnt/data`, which has a repository with the NixOS configuration files, and `/mnt/etc/nixos/configuration.nix` is a symbolic link to one of those files.

We are making an embedded system, and to simplify maintenance I want to keep all the source code (required during development) in one place and outside of the system partition.
