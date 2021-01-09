From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iwd: pull in upstream .link unit file
Date: Sat, 09 Jan 2021 00:43:46 +0000
Message-ID: <105775.c757064370@nixpkgs.nixlore.dev>
In-Reply-To: <105775@nixpkgs.nixlore.dev>
References: <105775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105775#issuecomment-757064370
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the terrible delay of this.

instead of referring to the file, we should probably "set the same contents by hand" via `systemd.network.links`, for visibility and overridability (and to match how we do this by zerotier). I doubt it'll change upstream that often.

See https://github.com/NixOS/nixpkgs/pull/82310 / https://github.com/NixOS/nixpkgs/pull/82941 for some background.

Can something like this be added to the 21.03 release notes file?

> The `iwd` module now installs the upstream-provided `80-iwd.link` file, which sets the `NamePolicy=` for all wlan devices to "keep kernel", to avoid race conditions between `iwd` and `networkd`. If you don't want this, set `systemd.network.links."80-iwd" = lib.mkForce {}`.
