From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to resume from hibernate with systemd initrd using btrfs
Date: Wed, 02 Aug 2023 05:37:33 +0000
Message-ID: <213122.c1661524215@nixpkgs.nixlore.dev>
In-Reply-To: <213122@nixpkgs.nixlore.dev>
References: <213122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213122#issuecomment-1661524215
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hughobrien Oh, I completely glossed over the fact that you're using ZFS. *Please don't try to hibernate with ZFS*. It is known to kill pools. There are things NixOS could do better to *help* mitigate this, but it's just something ZFS cannot safely do right now, even if the distro handles it as best as possible (which NixOS doesn't yet, making it worse).

Anyway, I'm aware it works *often enough* that people still want to use it, despite the risk of total loss of all pools. And given `boot.zfs.allowHibernation = true;`, it *should* work at least some of the time. So I'd be interested to know why it isn't working at all for you. That said, it's certainly a different bug than the original one in this issue. This issue was about the swap file becoming unusable for resume because the root fs was mounting too early and making the device busy. That's not an issue in your setup, as the swap is on a separate LV.
