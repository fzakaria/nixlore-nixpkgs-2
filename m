From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: please don't force push to haskell-updates
Date: Wed, 17 Feb 2021 17:53:11 +0000
Message-ID: <113374.c780735487@nixpkgs.nixlore.dev>
In-Reply-To: <113374@nixpkgs.nixlore.dev>
References: <113374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113374#issuecomment-780735487
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is what we don‘t do: We don‘t modify the history of haskell-updates during the week.

Here is what we do: On friday evening we cleanup the history of haskell-updates and merge it into master. Then we create a new branch incidentally also called haskell-updates, which at this point is a french branch-off from master. And because there happened a rebase in-between there is no way to fast-forward from the old branch to the new branch.

I don‘t think there is a solution to your problem other than a) not having an ugly history from the start (I don‘t see that happening our whole testing relies on the nightly updates) or b) not rebasing during merge. (Not sure about that solution.)

Incidentally not rebasing would be easier during merge. @peti often has to do some magic incantation to get the rebase right and curses a lot while doing so.^^

Anyways @poscat0x04, I am curious, can you elaborate a bit how that force-pushing actually introduces merge-conflicts which we wouldn‘t have without?
