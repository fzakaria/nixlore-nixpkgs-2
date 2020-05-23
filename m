From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lvm2: systemd fixes and update
Date: Sat, 23 May 2020 15:27:25 +0000
Message-ID: <88565.c633076133@nixpkgs.nixlore.dev>
In-Reply-To: <88565@nixpkgs.nixlore.dev>
References: <88565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88565#issuecomment-633076133
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked a bit more into this. Turns out `lvmetad` isn't part of `lvm2` anymore. `lvmpolld` still exists, though.

For turning them off there is `global/use_lvmpolld` and `activation/monitoring`.

The other daemons include some python d-bus stuff and cluster stuff (`lvmlockd`, `cmirrord`), but I'd not add them right now, as we don't use them and I don't really know how to test them.

As for tests, there is `nixos.tests.installer.lvm`, but it's pretty basic.

The main hold-up for extending `nixos/modules/tasks/lvm.nix` with thin support is that #46541 never got merged, for valid reasons, but with #72401 still in progress, not much has changed on that front.
