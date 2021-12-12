From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Semi-automatic replacement fetchPyPi with fetchFromGitHub
Date: Sun, 12 Dec 2021 16:48:46 +0000
Message-ID: <150251.c991931351@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251#issuecomment-991931351
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI there was a discussion around this before in #142236.

Yes, I see. It was discussed previously. Mostly the same arguments, but unfortunately ended with nothing.

> > At worst, they tempt distribution maintainer into not doing their job properly and not using, e. g autoreconfHook.
> I'm not sure I follow, why is someone "not doing their job properly" when using an existing `./configure`?

For same reasons as using upstream-provided binary is bad, building from the source is good. Attack surface, readiness for patching, etc. Was discussed in issue you mentioned.

> > Maintainer releases are rarely (raise hand if you ever did it) verified, either on their own nor to match content of the git repository, while (hopefully) thousands of eyes are gazing at git repository
> I'd argue that if a repository is important enough to be watched by "thousands of eyes", there are also people checking release tarballs.

You clearly have difference experience from mine. I do review git-diff for some of my dependencies, but I do it using "git log v1.0..v2.0". If distribution uses release archives, and they have differences no present in git, I would be fooled.
 
> Regarding the approach here, I'd suggest to discuss this in an issue first before opening such a large PR for two reasons:
> 
> * With tons of packages having a different source now, these will require a rebuild. Changed derivations mean that ofborg pings a lot of people for a change that isn't even safe to be merged in.
> * As you can see, especially python packages tend to change quite fast, so it will have a lot of merge conflicts to be resolved. If it's agreed to do that, one could file a PR and get it in rather quickly without these problems.

Making it in one PR is going to be hard anyway, since not all packages have git URL in machine-readable format, but yes, you are right, let's try to get RFC first.

Actually, I was quite surprised that this idea met any opposition.
