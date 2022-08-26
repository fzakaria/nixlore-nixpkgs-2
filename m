From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shutdown: Protect system from make-initrd-ng
Date: Fri, 26 Aug 2022 00:49:56 +0000
Message-ID: <185085.c1227894865@nixpkgs.nixlore.dev>
In-Reply-To: <185085@nixpkgs.nixlore.dev>
References: <185085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185085#issuecomment-1227894865
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pennae systemd [does not add default dependencies](https://github.com/systemd/systemd/blob/abd6faae80fa87ecc24a000447b86fc32499809d/src/core/mount.c#L529-L532) to `/run/initramfs`, so there's no `Conflicts=umount.target shutdown.target` like there normally is for mount units. There's even an [extra assurance in `nonunmountable_path`](https://github.com/systemd/systemd/blob/abd6faae80fa87ecc24a000447b86fc32499809d/src/shutdown/umount.c#L523-L529), just to be very sure `/run/initramfs` is safe.
