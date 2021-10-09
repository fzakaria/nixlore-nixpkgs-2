From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] prefetch-yarn-deps, fetchYarnDeps: init
Date: Sat, 09 Oct 2021 16:31:58 +0000
Message-ID: <140701.c939323921@nixpkgs.nixlore.dev>
In-Reply-To: <140701@nixpkgs.nixlore.dev>
References: <140701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140701#issuecomment-939323921
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It does not make the FOD more powerful, so I recommend to wire that file into the build independently of the FOD.

I wasn't thinking about multiple outputs here! You could produce the lock file in a separate non-FOD output or in a passthru attribute. This allows the derivation that performs the actual build to check whether the lock files match. And that's a mitigation for:

> The risk I am talking about is: Someone updates the src, but forgets to update the FOD hash. It will not attempt to build the FOD again, because the output for the old FOD hash is cached.


-------

> @roberth I'm not sure if I understand your other comments

I followed the items that were written earlier, causing some repetition. Sorry about that. I don't think you misunderstood anything or left anything unanswered.
