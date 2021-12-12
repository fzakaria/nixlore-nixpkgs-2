From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Semi-automatic replacement fetchPyPi with fetchFromGitHub
Date: Sun, 12 Dec 2021 14:31:56 +0000
Message-ID: <150251.c991908675@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251#issuecomment-991908675
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI there was a discussion around this before in https://github.com/NixOS/nixpkgs/pull/142236.

> At worst, they tempt distribution maintainer into not doing their job properly and not using, e. g autoreconfHook.

I'm not sure I follow, why is someone "not doing their job properly" when using an existing `./configure`?

> Maintainer releases are rarely (raise hand if you ever did it) verified, either on their own nor to match content of the git repository, while (hopefully) thousands of eyes are gazing at git repository

I'd argue that if a repository is important enough to be watched by "thousands of eyes", there are also people checking release tarballs.

Regarding the approach here, I'd suggest to discuss this in an issue first before opening such a large PR for two reasons:

* With tons of packages having a different source now, these will require a rebuild. Changed derivations mean that ofborg pings a lot of people for a change that isn't even safe to be merged in.
* As you can see, especially python packages tend to change quite fast, so it will have a lot of merge conflicts to be resolved. If it's agreed to do that, one could file a PR and get it in rather quickly without these problems.
