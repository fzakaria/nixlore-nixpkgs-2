From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-shutdown: use prebuilt shutdown ramfs derivation
Date: Sun, 19 Feb 2023 04:30:09 +0000
Message-ID: <216866.c1435866984@nixpkgs.nixlore.dev>
In-Reply-To: <216866@nixpkgs.nixlore.dev>
References: <216866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216866#issuecomment-1435866984
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could always copy the files out of the initrd *during initrd* so that we don't have to think about any kind of archive format stuff. Of course that relies on those files remaining intact all along until shutdown. Could mount the tmpfs at `/run/initramfs` with `ro` though I guess. Not sure... ~~I'd like to know how other distros do this part, if at all.~~ Ah, you pointed out in the other PR that they extract the initrd from the initrd manually. Looks like [they do this at shutdown via `ExecStop` on an otherwise dummy `oneshot` service that's started at boot with `RemainAfterExit=yes`](https://github.com/dracutdevs/dracut/blob/42e8f17c2481d33a3d6ba23f653c835e0cda6994/modules.d/98dracut-systemd/dracut-shutdown.service#L15)
