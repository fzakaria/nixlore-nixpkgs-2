From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue: remove overuses of `with lib;`
Date: Mon, 16 Sep 2024 22:05:03 +0000
Message-ID: <208242.c2354109610@nixpkgs.nixlore.dev>
In-Reply-To: <208242@nixpkgs.nixlore.dev>
References: <208242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208242#issuecomment-2354109610
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any performance benefit from this?

Definitely yes: `with` requires a round of evaluation, while the explicit `inherit` does not.

> 
> I don't really like this change, you're basically asking people to explicitly either enumerate all the functions they use from a set or always add `lib.` to it. 

`with` is all-or-all, it does not provide the granularity of `inherit`.
The enumeration of all used functions is at least justified, because many languages like Python and C do this in some degree.

> I agree that it is harder for someone who is not involved or just starting out to figure out the ancestry, but this should be a maintainer's decision, rather than an enforcement?

This is not a simple matter of taste, it can change the evaluation result, as eclairevoyant (In Memorian) has shown a long time ago. Summarizing their discovery, `version` can come from package and from `lib` too.
