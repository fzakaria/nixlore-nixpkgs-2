From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dbqn, dbqn-native: 2021-10-02 -> 2021-10-05
Date: Tue, 05 Oct 2021 18:05:11 +0000
Message-ID: <140601.c934642463@nixpkgs.nixlore.dev>
In-Reply-To: <140601@nixpkgs.nixlore.dev>
References: <140601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140601#issuecomment-934642463
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't see why, each commit builds on its own and contains an atomic change, with added context. Doing it this way improves stuff like bisects etc.

Nixpkgs is not a typical monolytic software like, well, the Linux kernel. Such concerns like "atomic, buildable changes" don't apply here the same way they would apply out there.
Indeed, in a huge kernel like Linux, a single line can require a whole new version - once upon a time a single line was the reason behind a race condition. This is way less likely in Nixpkgs.

The changes you did here are small and with low to no impact. No one of them are bugfixes or require huge rebuilds. The only serious modification here is the closure size shrinking.

Indeed, the one you make for reusing the `build8` script is merely a cleaner way to do the same thing, there is no conceptual difference between the expression before and after this particular modification.
(Just for the record, it is (was?) a good solution; nonetheless it is conceptually the same thing.)

Further, this PR is restricted to one single file, and all these changes were made at the same day by the same person (you). The comments you made in the commit messages are way bigger than each patch, indeed.

This pulverization does not help stuff like bisections. On the contrary, by creating four commits, it would generate 16 possible routes for a bisection - _from one single file modified in one single day by one single person_.

In the event of a bug-hunting, is way easier to read the entire expression and the commit message explaining the modifications instead of the various patches, one for each commit.
