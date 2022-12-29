From: "aecay" <aecay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: mitigate data loss issues when resuming from hibernate
Date: Thu, 29 Dec 2022 18:05:39 +0000
Message-ID: <208037.c1367498871@nixpkgs.nixlore.dev>
In-Reply-To: <208037@nixpkgs.nixlore.dev>
References: <208037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208037#issuecomment-1367498871
X-GitHub-Login: aecay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NiklasGollenstede thanks for your comments :slightly_smiling_face: 

> only after having tests that:
> - show that the issue exists before this patch
> - and that it is solved with it

How would this work?  (In your answer, you can assume that I know next to nothing about nixos's test architecture, which would be true!)  AFAIK, the data corruption bug (which I have never experienced myself, knock on wood) is something that happens only rarely, even when the conditions that trigger it are met (import a ZFS pool early in the boot process, then resume into an image where that pool is already imported).

I can understand writing tests that cause the import-then-resume situation to occur.  But I don't predict that such a test will reliably be broken without these fixes.  We might need to run the test dozens of times to observe a failure.

> It should probably be considered (and documented as) a potentially breaking change

What use cases would it break?  The only one I can think of would be resuming from swap on a zvol.  But every guide to swap/hibernation/zfs that I have read warns against that in pretty strong terms (examples from [arch wiki](https://wiki.archlinux.org/title/ZFS#Swap_volume); [nixos wiki](https://nixos.wiki/wiki/ZFS)).  So while this change is technically breaking for that use case, I'd welcome any opinions about whether it's important to call out in a changelog a breaking change to a workflow that's already explicitly flagged as broken/not working.  (Or maybe you have case[s] in mind other than resume-from-zvol-swap that would be broken by this change?)

> This should probably come together with removing / defaulting to true boot.zfs.allowHibernation

Yes, that would seem to make sense :+1: I will refrain from adding it to this PR for now, but if a consensus emerges around merging something like this change then I will change the setting to true in the next round of changes.
