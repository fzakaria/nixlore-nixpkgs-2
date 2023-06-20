From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: expunge functions from platforms
Date: Tue, 20 Jun 2023 00:39:41 +0000
Message-ID: <238331.r1487067630@nixpkgs.nixlore.dev>
In-Reply-To: <238331@nixpkgs.nixlore.dev>
References: <238331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238331#pullrequestreview-1487067630
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I humbly request to stay compatible with 23.05 until its EOL in December.
While this is a serious problem and I agree with the solution, it creates a breaking change for third-party packagers, who will have to add conditionals to deal with the release vs unstable.

We should not break the ecosystem unless it's necessary, and in this case, like most cases, it isn't.

With fixes like https://github.com/NixOS/nixpkgs/pull/237427 and https://github.com/NixOS/nixpkgs/pull/237512, we can ensure that the "bad" equality actually works in the cases that we care about, and we're lucky enough that our usage of these values _is_ very restricted.

Now as for the plan specifically, my main requirement is that someone who maintains a repo with a package that cares about cross compilation will have the option to switch _completely_ as soon as they learn that they need to make a switch. This means that all supported releases (and unstable) must support the new way of doing things before they make the change.

Essentially what that means for this change is to add the new functions to `lib`, but keep the functions on the platform values in place until the 23.05 is EOL.

The same restriction should apply to "mere" warnings as well. In practice a warning is at least as bad for a third-party maintainer, because users will complain about it, and if they can't act on the warning yet, they're stuck with an unsolvable issue.
