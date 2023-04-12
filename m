From: "vamega" <vamega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyrosimple: init at 2.7.0
Date: Wed, 12 Apr 2023 17:26:30 +0000
Message-ID: <223712.c1505656702@nixpkgs.nixlore.dev>
In-Reply-To: <223712@nixpkgs.nixlore.dev>
References: <223712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223712#issuecomment-1505656702
X-GitHub-Login: vamega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the [changelog](https://pagure.io/python-daemon/blob/main/f/ChangeLog) for `python-daemon`, it's only a bump for it's transitive dependency on setuptools, which is satisfied by the setuptools in nixpkgs.

You could you the `pythonRelaxDepsHook` to ignore that dependency bound. Maybe add a comment that it should be removed when next updating this package if `python-daemon` has been updated by then.

I had a few of these in my original derivation, but eventually submitted the CR's to upgrade the other packages so that wasn't necessary.

If you're sick of updating this, the current set of changes for 2.7.0 look good to me, can merge that and the update to 2.7. can come at another time.

Having a single PR is nice, since it reduces the number of PRs the nixpkgs committers have to review (i'm not a committer). Since the lead time can be long to get things reviewed, it's good to get it in earlier.
