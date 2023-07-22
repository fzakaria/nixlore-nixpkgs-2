From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jesec-rtorrent: Add patch to prevent segfault
Date: Sat, 22 Jul 2023 04:36:56 +0000
Message-ID: <244416.c1646453439@nixpkgs.nixlore.dev>
In-Reply-To: <244416@nixpkgs.nixlore.dev>
References: <244416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244416#issuecomment-1646453439
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, a few things:

It turns out that the original upstream patch (https://github.com/rakshasa/rtorrent/commit/92bec88d0904bfb31c808085c2fd0f22d0ec8db7) can't be cleanly applied to jesec's tree (or at least, the tag we pull now) as I thought, so this route was probably the best to go at the time.

@vamega, thank you for the PR, and apologies that your notifications have blown up a tad from me here. Out of curiosity, did this issue just manifest in unstable? I can't reproduce from a Nixpkgs version in early July, so I imagine we bumped GCC or toggled some hardening setting (as mentioned in the upstream PR) that caused this to manifest. Nonetheless, thank you for spotting this and fixing it.

@AndersonTorres, while I appreciate the quick merge fixing (from what I can tell) a pretty major issue, I'd rather you at least wait for me to review it as a co-maintainer of the package. I admit I'm not the easiest person to get a hold of nowadays, most of which is my fault, but I'm going to try to fix my inbox a bit/curb my GitHub notifications so things that need to reach me do so promptly. But please do at least give me 24 hours or so to respond 🙁

I also don't really understand your push to want to fetch an unstable version of rTorrent -- as software that could go deleting a ton of files that people definitely don't want deleted, I'm not a fan of the prospect of pushing an unstable tag unless we really have to. I'd appreciate it if you could explain your thought process regarding that, just for my understanding if nothing else.

Happy to clarify any of the above if needed, just let me know. Thanks.
