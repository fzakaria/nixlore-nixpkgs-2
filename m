From: "mucaho" <mucaho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protege-distribution: init at 5.5.0
Date: Mon, 21 Jun 2021 11:10:23 +0000
Message-ID: <127396.c864947179@nixpkgs.nixlore.dev>
In-Reply-To: <127396@nixpkgs.nixlore.dev>
References: <127396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127396#issuecomment-864947179
X-GitHub-Login: mucaho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anyway, I was also surprised by the merge and definitely would have been willing to discuss with you.

My comment was intended for the reviewer, in this case @SuperSandro2000 .
In the effort to get the huge numbers of PRs reviewed and merged, he may have missed comparing the old and new PR.
In the end, it doesn't matter, I just propose a few more changes to the current master version.

----

> @mucaho Whether it was unnecessary I think is up for debate [...]

These hard-coded replacements give in my opinion little value compared to the additional complexity of maintaining them.
I have been using protege using the previous PR's definition for nearly a year now with no observed issues in regards to the changes made by these replacements - these replacements affect non-issues in my opinion.

**_Suggestion 1_:** As you can see, I feel strongly in favor of removing these hard-coded sed replacement statements, but would like to hear your motivation behind those still.

> [...] surely the patching process would need to be modified to a greater extent if a new launcher script was to be released.
> Considering the very long release cycle of the tool and the fact that I _will_ maintain it and be sure to update it accordingly as (hopefully) new versions come out, I don't think it will be a big problem.

This is a noble goal, however in reality different people commit updates and changes to the package, which is evident by some package maintainers not being involved any more.
I think the package definition should be as simple and stupid as possible for other people to understand and adapt it, while still addressing any noteworthy issues.

**_Suggestion 2_:** The second thing I would like to see addressed is how the desktop icons get created. In the current version only a 128x128 ico file is put in to the share folder, whereas in the previously proposed version the code used the built-in icoToHiColorTheme converter tool which created multiple icons of different sizes.

The rest looks good to me, and even fixes some licensing attributes and the placement of the package in the top-level definition 👍 

------

Pinging the people previously involved with this package if they would like to add something to this discussion: @doronbehar , @mgttlinger , @JonathanReeve .
