From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirtd: "Cannot find 'parted' in path" when creating volume
Date: Tue, 26 Jul 2022 03:17:43 +0000
Message-ID: <182835.c1194946805@nixpkgs.nixlore.dev>
In-Reply-To: <182835@nixpkgs.nixlore.dev>
References: <182835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182835#issuecomment-1194946805
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That won't work, it seems like we need to wrap `virsh` to include `parted` in its `PATH`. I'll take a look.

You most likely need to add it to `systemd.services.libvirtd.path` in `nixos/modules/virtualisation/libvirtd.nix` because libvirtd will probably call it.
