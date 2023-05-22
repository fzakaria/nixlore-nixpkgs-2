From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spark: 3.2.2 -> 3.4.0
Date: Mon, 22 May 2023 10:25:27 +0000
Message-ID: <230737.c1556965384@nixpkgs.nixlore.dev>
In-Reply-To: <230737@nixpkgs.nixlore.dev>
References: <230737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230737#issuecomment-1556965384
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2.4 had been marked as broken over a year ago. Its last release being in 2021, I agree with its removal before 23.05, but it should not have been removed two years ago. Even 3.2, despite being out of its "18 month support window", had its latest release just last month. Take a second to think if it makes any sense at all to remove a package released last month as "EoL".

Spark often has breaking API changes across even minor versions. The dev effort needed to keep codebases up to date sometimes can't keep up with the pace of new releases. Removing a package the microsecond it is out of support will greatly inconvenience users. There is a very good reason python 2.7 is still only marked broken and not removed outright, 2.5 years after EoL.

I don't know what your scope of use for spark is, but as someone that maintains and uses multiple large spark clusters, I can tell you that the changes you have merged here will be a big inconvenience for me and others like me if I'm not able to get these reverted before 23.05. I will open a PR with all three of the current stable releases present (and a backport for 23.05 in case it doesn't get merged in time).

see https://discourse.nixos.org/t/what-should-stable-nixos-prioritize/9646/83

I see that the other maintainers have not touched spark in the last couple of years. Ofborg only seems to request reviews from maintainers that are members of the Nix org on github. Ofborg's quirks aside, I've seen more trivial PRs remain open for months as people nitpick it to death. I don't understand how a change this significant got merged a couple of days after the PR was opened, with just a "LGTM".

EDIT: re:194748, I saw it after it was merged, but didn't see the need to say anything because it was just a patch version bump that did not break anything.
