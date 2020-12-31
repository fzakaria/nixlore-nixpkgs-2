From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-confinement: use /var/empty as chroot mountpoint
Date: Thu, 31 Dec 2020 22:14:25 +0000
Message-ID: <108028.c753216782@nixpkgs.nixlore.dev>
In-Reply-To: <108028@nixpkgs.nixlore.dev>
References: <108028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108028#issuecomment-753216782
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Mic92: Just ran a working version of the test with this change and it floods the logs with `Failed to create directory at /var/empty/usr: Operation not permitted`. While it didn't create that directory even when running as root, the fact that `systemd` even _tries_ to create it is something why we should be paranoid also add an additional check in the test to make sure `/var/empty` stays that way.
> 
> Now the only ugliness is the (non-fatal) failure message, which for some reason does not occur when mounting the `tmpfs` inside a store path.

How about mounting it read-only?
