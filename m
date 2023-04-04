From: "mrobbetts" <mrobbetts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "bind: remove hard-coded `allow-query` config setting"
Date: Tue, 04 Apr 2023 22:27:18 +0000
Message-ID: <224712.c1496679478@nixpkgs.nixlore.dev>
In-Reply-To: <224712@nixpkgs.nixlore.dev>
References: <224712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224712#issuecomment-1496679478
X-GitHub-Login: mrobbetts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Must we revert? (I think) we do want the ability given by the original change, and I believe we can satisfy everyone with the right change. Perhaps it is operationally better to revert and submit a new change...

In terms of raw complexity, a temporary workaround should be straightforward (just by adding `allow-query { all; }` to each zone's `extraConfig`), and in many ways, I think this behavior more closely resembles what an experienced BIND user would expect.

I do see we have obviously changed behavior, which should absolutely be documented and called out, but I think there's a case to be made that this behavior is more "right" going forward.
