From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lomiri.history-service: init at 0.4
Date: Wed, 20 Dec 2023 15:11:06 +0000
Message-ID: <261031.c1864640778@nixpkgs.nixlore.dev>
In-Reply-To: <261031@nixpkgs.nixlore.dev>
References: <261031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261031#issuecomment-1864640778
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have opened an issue about the flakiness upstream, since this also affects their infra: https://gitlab.com/ubports/development/core/history-service/-/issues/13

One possible, easy workaround would be to increase the amount of time all of those tests wait for the signal they're checking for for to be emitted. The current timeout is the default 5s one, Qt's test infra actually waits for 2x that and prints an additional message if the comparison passes after the intended timeout, but before 2x of it.

Unfortunately, building `history-service` on my current hardware takes at least 17 minutes, so this is kind of a chore to test. And in 4/4 local runs, I didn't hit this issue a single time. And the failure on OfBorg doesn't print this extra message, so it's hard to tell what happened or when the signal would've been emitted.

I'll try vendoring a patch to increase the per-check timeout to something higher - maybe 20 seconds for now, in case the test that timed out on OfBorg would've passed after the arbitrary 2x timeout extension. If that works locally & on OfBorg, then I'll test it afew more times when I'm back home. If it also works there, then I'd be in favour of keeping this vendored for awhile and watching Hydra to see if it ever has any issues like this. If that all works, then I'll send it upstream to see if they think it's good enough. Otherwise, I'll try to disable these tests and see if upstream has any opinions on how to solve this.

Edit: Well it worked for many dozens of runs locally, even before the patch, but OfBorg says the patch didn't help… I'll leave this to upstream to figure out, let's see if we can disable them without loosing all test cases of the SQL schema.
