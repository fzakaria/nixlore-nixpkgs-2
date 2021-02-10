From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: 247.2 -> 247.3
Date: Wed, 10 Feb 2021 22:55:00 +0000
Message-ID: <111786.c777090005@nixpkgs.nixlore.dev>
In-Reply-To: <111786@nixpkgs.nixlore.dev>
References: <111786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111786#issuecomment-777090005
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Aside from the fact that the `systemd-mutable/` directory is considered a requirement (or an obstacle if you will) for Dysnomia (that by itself is not something you should consider an impediment for applying this change), it is also used by the [Nix process management framework](https://github.com/svanderburg/nix-processmgmt) to make deployments of generated systemd units possible, both on NixOS and conventional Linux distributions that have systemd and Nix installed.

I don't think other distributions read from `/etc/systemd-mutable/system` either, but Dysnomia writes to `/etc/systemd/system` there. If you want to keep using `/etc/systemd-mutable/system`, you can still override systemd via `systemd.package`, to also read from that path, without having to recompile the world - but I don't think it belongs into the "vanilla systemd" we link so many packages with.

> If you remove this feature, then there is no longer a mutable directory in which you can store arbitrary systemd units. Managing systemd units can only be done by installing packages in the global Nix profile or the system profile (that themselves are immutable), basically introducing an all or nothing approach when it comes to working with systemd (meaning you always have to use Nix, or you can't change systemd's state).
> Although for most the most common NixOS' use cases this is typically fine. I also consider it a useful feature to still have the ability experiment with systemd and deploy experimental systemd units during development, without requiring me to continuously update and redeploy my system configuration. (For example: for certain development projects, I tend to use this directory to regularly check whether my systemd unit is still doing the right thing).

There still is a very mutable location, `/run/systemd/system/*`, which works for quick testing during development. Some part in dysnomia could also copy things over from some persistent, but mutable location to that place, to avoid having to use a custom systemd package on "dysnomia/nix-processmgmt" systems.
