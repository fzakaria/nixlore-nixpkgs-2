From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: mitigate data loss issues when resuming from hibernate
Date: Mon, 05 Jun 2023 01:34:42 +0000
Message-ID: <208037.c1575911390@nixpkgs.nixlore.dev>
In-Reply-To: <208037@nixpkgs.nixlore.dev>
References: <208037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208037#issuecomment-1575911390
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some conversation with some more knowledgeable than I: ZFS should probably not be considered safe to resume after hibernation, even if initrd handles it carefully. From [a comment on a openzfs/zfs issue](https://github.com/openzfs/zfs/issues/260#issuecomment-982142240):

> Maybe one more remark regarding just how brittle hibernation currently is: hibernation does a system-wide [sync prior to "freezing" userspace and kernel threads](https://elixir.bootlin.com/linux/v5.10.82/source/kernel/power/hibernate.c#L730). But there is no transactionality here, i.e., userspace and kernel threads can continue to dirty DMU state, issue and execute ZIOs to the pool, until they are "frozen" (sigh, naming, it should be called "descheduled for hibernation").

So ZIOs can occur and end up forgotten in the interim between that system-wide sync and the actual freeze, meaning the hibernation image that you would resume from is essentially from the past compared to the data physically on the disks.

All this is to say: `boot.zfs.allowHibernation` should *always* be false, because although data corruption is (arguably) rare, it is an inevitability. ZFS simply lacks safety guarantees for hibernation at the moment. There have been discussions on how to fix this, but nothing has been implemented.
