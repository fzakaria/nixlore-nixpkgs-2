From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] systems/architecture: bump default architecture to x86-64-v2
Date: Fri, 23 Dec 2022 16:00:29 +0000
Message-ID: <202526.c1364066124@nixpkgs.nixlore.dev>
In-Reply-To: <202526@nixpkgs.nixlore.dev>
References: <202526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202526#issuecomment-1364066124
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RHEL rationale: https://developers.redhat.com/blog/2021/01/05/building-red-hat-enterprise-linux-9-for-the-x86-64-v2-microarchitecture-level#background_of_the_x86_64_microarchitecture_levels
Archlinux RFC: https://gitlab.archlinux.org/archlinux/rfcs/-/merge_requests/2/diffs (mentions of improvements)
OpenSUSE: https://www.theregister.com/2022/11/30/opensuse_drops_x86_32/

Here: https://www.theregister.com/AMP/2022/07/26/suse_adaptable_linux_platform/ it is said x86_64-v2 processors are around ~2008-2011. 

In my personal experience of homelabbing and cloud providers (famous Atom processors), those processors are in circulation, taking a PowerEdge R710 (which are now VERY old, power hungry, etc.), the processors in there are also of Nehalem generation.

Certainly, PowerEdge 2850 (Intel Xeon SL8MA TD428 for example.) and similar servers are not going to support NixOS with this change.

But I am in favor of getting those machines recycled honestly, I am not sure keeping them around is benefitting anyone, be it electricity, ecology, maintenance people, inherit risk of having them in your assets.

That being said, on my NextCloud virtual machine on an x86_64-v3 baremetal server (PowerEdge R720), I do spend a lot of time in the kernel doing `crypto_aes_encrypt` (measured with `perf`). I think having a `aes-ni`-enabled OpenSSL would bring "easy" improvements though I did not measure them yet.

If we do decide to stay on x86_64, I would argue, given the fact that everyone who switched to that level, *including enterprise distributions*, the burden of the proof, i.e. collecting the fact that there are still too many offerings for this machine and potential actual users, are on the people who want to maintain this status-quo.

Of course, our alternatives could be:

- to duplicate the jobsets if we can get more hands and money to have builders for that, but if we could do that, I would spend that money on getting x86_64-v3.
- offering a non-rolling release Hydra for x86_64 (sounds reasonable to me)

etc.
