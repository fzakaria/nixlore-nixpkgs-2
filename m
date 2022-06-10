From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftrace: Pull tools into PATH
Date: Fri, 10 Jun 2022 00:48:48 +0000
Message-ID: <176158.c1151759571@nixpkgs.nixlore.dev>
In-Reply-To: <176158@nixpkgs.nixlore.dev>
References: <176158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176158#issuecomment-1151759571
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't see any value in such a wrapper.

providing an alternative without notifying the user about it is useless, we'll have the same breakage you're fearing now when/if we remove the tools directory later, or we'll need to keep the tools directory forever which is bloat.

> Either symlink tools into scope and leave the original scripts in their original paths, causing no harm/churn whatsoever.

The churn is minimal but this is still bloat -- you agreed "This wouldn't be forever."

> Or move scripts into bin, maybe put a line into release notes, and be done with it.

That was my first suggestion :)

> bcc

agreed. I didn't realize bcc already symlinked the tools; I guess we'll want to do the same with it when/if something is decided.

Either way as said at the end of my previous comment this is still an improvement: I'm happy with just a symlink for now, but a cleanup should be discussed/planned/whatever. I don't care if this happens in this PR or an issue or directly in a later PR.
