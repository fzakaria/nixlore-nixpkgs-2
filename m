From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/grub: generate BLS entries
Date: Sat, 01 Mar 2025 06:21:19 +0000
Message-ID: <95901.r2652257425@nixpkgs.nixlore.dev>
In-Reply-To: <95901@nixpkgs.nixlore.dev>
References: <95901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95901#pullrequestreview-2652257425
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In hindsight, I reverted this PR thinking there was more wrong with it than there ended up being. That said, I do still think it was correct to revert it.

The issues with NixOS taking excessive ownership over BLS must be addressed. We cannot be deleting other OSes entries, and we cannot be deleting another OS's `loader.conf` for a grub that won't use it. Additionally, I think at minimum it must be possible to disable this, and I'm not convinced it's good for it to be enabled by default.

But in the bigger picture, I question the premise of the PR. Rather than implementing BLS twice, it seems more reasonable to me to have a separate module for implementing BLS that both systemd-boot and grub can use. That way they share the same logic for populating and garbage collecting BLS files.

Finally, @rnhmjoj, this PR touches a system critical component. It had been inactive for years. It hadn't been reviewed in years. And you didn't request any reviews when you recently restarted work on it. Yet you self-merged it anyway. That is out of line and IMO grounds for removal of the commit bit.
