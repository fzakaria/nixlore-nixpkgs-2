From: "BeneSim" <BeneSim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: photoprism: thinks assests location is read-only filesystem
Date: Sat, 25 Feb 2023 09:29:47 +0000
Message-ID: <218061.c1445040213@nixpkgs.nixlore.dev>
In-Reply-To: <218061@nixpkgs.nixlore.dev>
References: <218061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218061#issuecomment-1445040213
X-GitHub-Login: BeneSim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, while its true that I'm the maintainer of photoprism I wasn't actually involved in the creation or review of the nixos module nor did I ever use it since. The nixos module has been thankfully contributed by @Stunkymonkey who is also the maintainer for the module. 

That being said, giving the config a quick glance I'd imagine that it has something to do with the `DynamicUser` Option https://github.com/NixOS/nixpkgs/blob/b3e65bf87264517e573eb3cd9c4bdb7b7ed7dd22/nixos/modules/services/web-apps/photoprism.nix#L103 which [is very restrictive](https://www.freedesktop.org/software/systemd/man/systemd.exec.html#DynamicUser=). Particular when it comes to writing to the filesystem.

From my perspective the only way to write the state is using the `StateDirectory` directive which must be relative (to `/var/lib`) and is currently hardcoded to `photoprism` https://github.com/NixOS/nixpkgs/blob/b3e65bf87264517e573eb3cd9c4bdb7b7ed7dd22/nixos/modules/services/web-apps/photoprism.nix#L104 .

So if I'm not mistaken settings of `storagePath` other than `/var/lib/photoprism` or maybe something below that root shouldn't work at the moment. 

I guess this could be fixed by adding `cfg.storagePath` to `ReadWritePaths`, however then we would need to deal with the UID/GID recycling of `DynamicUser`. We could remove the `cfg.storagePath`, I suppose you're always free to mount whatever you want to `/var/lib/photoprism` be it a btrfs subvolume or a bind mount or something similar. 

Maybe @Stunkymonkey has some more insights what the issue might be or how to properly fix it.
