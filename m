From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: expunge functions from platforms
Date: Fri, 23 Jun 2023 10:39:48 +0000
Message-ID: <238331.c1604090579@nixpkgs.nixlore.dev>
In-Reply-To: <238331@nixpkgs.nixlore.dev>
References: <238331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238331#issuecomment-1604090579
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please first make a PR (this one or a new one) that does not remove the functions and does not change the functions' behavior.

I think a good compromise here would be to add the new functions, backport them to stable (which is valid because it's a purely additive change, like a package addition), and then add the deprecation warning on unstable a couple of days later.

That way, maintainers of out-of-tree code that should work on both stable and unstable don't have to maintain two separate code paths, resolving the issue @roberth is worried about, without this turning into a six month long project for @amjoseph-nixpkgs.
