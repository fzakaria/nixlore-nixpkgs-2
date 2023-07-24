From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `/run/wrappers` not mounted when `boot.initrd.systemd.enable = true`
Date: Mon, 24 Jul 2023 06:20:37 +0000
Message-ID: <244737.c1647284111@nixpkgs.nixlore.dev>
In-Reply-To: <244737@nixpkgs.nixlore.dev>
References: <244737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244737#issuecomment-1647284111
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I can confirm that `systemd-fstab-generator` runs and succeeds, along with other generators, before `initrd-fs.target` is reached.

However, in this case I think it doesn't matter whether `systemd-fstab-generator` is being invoked, because `/run/wrappers` is not part of `/etc/fstab` so `systemd-fstab-generator` would never add a dependency between the `sysroot-run-wrappers.mount` unit and the `initrd-fs.target` unit.

In fact `/sysroot/run/wrappers` is mounted only **after** the `initrd-fs.target` target is reached, as part of the `initrd-nixos-activation.service`.

So I guess this is why `/sysroot/run/wrappers` is being unmounted?

Or is there any other generator that is supposed to create this dependency? With this amount of obfuscation in systemd's implementation it's hard to tell... :)
