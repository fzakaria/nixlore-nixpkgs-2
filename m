From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cura: 4.7.1 -> 4.8.0
Date: Mon, 16 Nov 2020 23:11:03 +0000
Message-ID: <103941.c728385390@nixpkgs.nixlore.dev>
In-Reply-To: <103941@nixpkgs.nixlore.dev>
References: <103941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103941#issuecomment-728385390
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's odd, I wonder why I didn't get the same error. I've updated the SHA. Thanks for testing!

Perhaps you did the update, putting in that SHA and it was right at the time, and then changed the URL/version again but forgot to update the SHA, and it didn't re-download it to re-hash it because `fetchFromGitHub` produces a _fixed-output derivation_ that downloads only when you don't already have that SHA.

I didn't have the SHA, so for me it downloaded. This is a common pitfall.

> `cura: Fix SHA for fdm_materials

Please fix up the wrong commit using `git rebase --interactive` (e.g. [here](https://thoughtbot.com/blog/git-interactive-rebase-squash-amend-rewriting-history) or [here](https://git-scm.com/book/en/v2/Git-Tools-Rewriting-History)) and force-pushing, so that the wrong one doesn't make it into the history.
