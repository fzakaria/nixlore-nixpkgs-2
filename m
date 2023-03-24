From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] CLOSED shavee: init at 0.5.1
Date: Fri, 24 Mar 2023 06:04:49 +0000
Message-ID: <220515.c1482300047@nixpkgs.nixlore.dev>
In-Reply-To: <220515@nixpkgs.nixlore.dev>
References: <220515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220515#issuecomment-1482300047
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These changes were already made and submitted using the same comment at once. I'll keep this in mind for the future but do you want me to start over?

You have 8 commits now in your branch, of which two are merge commits even.

Please use an interactive rebase with a force push afterwards.

If you have no clue how to do that properly, please let me know and I will try to do the rebase for you  (not sure if I can force push on another persons PR).

This rebase would be a bit more annoying than usual, as f3215c71aa82437e2ca940eadeec2bcd8b0ab00f (which adds you to the maintainers list) also touches the actual packages expression, which shouldn't even exist at that point in time.

But in your rebase you would take that commit first and `edit` it, removing the changes to the packages expression, just keeping the addition to the maintainers list.

The second commit will be the one you currently have first, and you `pick` it. the remaining commits should be kept in their current order if I see correctly and marked `fixup`.

Also a small tip for the future: never work on `master`/`main`, always create a "feature" branch for any PR. That makes such things much easier usually.
