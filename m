From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enable automerge in GitHub settings?
Date: Sat, 20 Feb 2021 02:02:47 +0000
Message-ID: <113354.c782521603@nixpkgs.nixlore.dev>
In-Reply-To: <113354@nixpkgs.nixlore.dev>
References: <113354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113354#issuecomment-782521603
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 The GitHub settings let you pick which CI checks are required before auto-merge.

The problem that if you make _all_ checks required, then you can no longer merge things where some checks fail/timeout.  This is a problem for things like the darwin checks.

If you instead make only some checks required, then I think auto-merge might merge the PR before all the checks have finished running.  There may be times you are actually really interested in the result of darwin ofborg.

Also, @domenkozar points out that if you make checks required, you can no longer commit directly to `master`.  (I'm assuming this means without making a PR.)

Personally I feel like this is probably a good thing, but I imagine it might break some people's workflow, so we'd probably have to think long and hard about that before making this change.
