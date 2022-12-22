From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: merge concatMapAttrs recursively
Date: Thu, 22 Dec 2022 17:34:30 +0000
Message-ID: <206965.c1363162723@nixpkgs.nixlore.dev>
In-Reply-To: <206965@nixpkgs.nixlore.dev>
References: <206965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206965#issuecomment-1363162723
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I take back my previous comment. A truly recursive `concatMapAttrs` would not just merge one layer of values recursively, but merge each layer of values recursively. This is how I misunderstood this PR.

Instead of recursion, the new function seems to be about combining attribute values instead of picking one, so I think `zipWithAttrs` is the appropriate alternative to a "recursive" `concatMapAttrs`.
Perhaps this alternative could be documented in `concatMapAttrs`.
