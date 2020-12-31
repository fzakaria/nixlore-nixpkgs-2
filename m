From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-confinement: use /var/empty as chroot mountpoint
Date: Thu, 31 Dec 2020 11:19:51 +0000
Message-ID: <108028.c752929405@nixpkgs.nixlore.dev>
In-Reply-To: <108028@nixpkgs.nixlore.dev>
References: <108028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108028#issuecomment-752929405
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It becomes a problem if the service tries to use nix commands. i.e. I use systemd confinement to run my ci runner in a chroot: https://github.com/Mic92/dotfiles/blob/279819a5d20d281555ab679bae471faa4875eec6/nixos/eve/modules/drone.nix#L73

Okay, granted, this is indeed a problem, for example if you want to use it to confine Hydra.

> It is general unsound to mount stuff into store paths because it can also confuse nix-store when checking the integrity of derivations or even worse garbage collection.

Those bind mounts are private mounts, so applications not sharing the same namespace are unaffected.

> Also it is a bit faster when building since it saves one derivation and we create this directory with systemd.

Originally I was even [re-using the merged systemd units](https://github.com/headcounter/shabitica/blob/3a3a88d8148234dd3eeec221d3823dd7724d6530/modules/imageproxy.nix#L131) so it would be as "fast" but probably would confuse everyone, so I eventually went for a dedicated empty store path.

The reason why I refrained use `/var/empty` or even temporary paths was that I wanted to make sure that the path is read-only in the first place, even for the root user to prevent accidentally dropping files in that directory. Given that the service will fail whenever the `tmpfs` couldn't be mounted, we can however reasonably assume that something like that will never happen.
