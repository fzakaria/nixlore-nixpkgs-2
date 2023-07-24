From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `/run/wrappers` not mounted when `boot.initrd.systemd.enable = true`
Date: Mon, 24 Jul 2023 03:46:14 +0000
Message-ID: <244737.c1647154560@nixpkgs.nixlore.dev>
In-Reply-To: <244737@nixpkgs.nixlore.dev>
References: <244737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244737#issuecomment-1647154560
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've checked the logs and I've noticed the following events happen in order:

1. `initrd-nixos-activation.service` seems to run successfully. Presumably, this is when `/run/wrappers` gets mounted inside the `/sysroot` chroot.
2. Afterwards, `initrd-cleanup.service` starts
3. Then `/sysroot/run/wrappers` get unmounted, along with other mountpoints under `/sysroot`
4. Finally, the "Switch Root" service is started

So it seems that `/run/wrappers` gets unmounted just before switching the root and then the activation script does not run again, so it never gets remounted afterwards.

Presumably, `/run/wrappers` got unmounted due to the `systemctl isolate` command, which stops all the mount units that are not dependencies of the switch-root target?
