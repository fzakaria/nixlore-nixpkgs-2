From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] tzdata: 2023a -> 2023c
Date: Fri, 31 Mar 2023 16:49:28 +0000
Message-ID: <224069.c1492257639@nixpkgs.nixlore.dev>
In-Reply-To: <224069@nixpkgs.nixlore.dev>
References: <224069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224069#issuecomment-1492257639
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see the argument. Functionally, the two versions are identical (I diffed the source files, they differ only in commentary, News file, documentation, version file). Regarding mass rebuild:
- Does it make a difference for master?
  To my understanding it does not, because the previous updates are not yet in staging-next, https://nixpk.gs/pr-tracker.html?pr=223405, so we would not cause a mass rebuild which anyway would happen.
- Does it make a difference for 22.11?
  As I understand it, it causes mass rebuild because this update would have to go into the next staging-next-22.11 cycle. The previous updates are already in the current staging-next, https://nixpk.gs/pr-tracker.html?pr=223423.

If the above is correct, maybe the solution is to update only for master and remove the backport-staging 22.11 label?

Or better not update at all, so that a future 2023a -> 2023d is easier to apply to both branches? Apart from the old looking version number, it should be just fine. If you are convinced this is better, you may close the PR without merging.
