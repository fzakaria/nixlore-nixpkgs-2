From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] hugo: 0.85.0 -> 0.86.0
Date: Mon, 26 Jul 2021 20:16:32 +0000
Message-ID: <131322.c886997283@nixpkgs.nixlore.dev>
In-Reply-To: <131322@nixpkgs.nixlore.dev>
References: <131322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131322#issuecomment-886997283
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't remember that there were some serious attempts to be as strict as e.g. RHEL in regards to a backporting policy. If we want such a policy-change, this should be discussed with the entire community (e.g. in Discourse or in an RFC). Until now I can only remember that this came up in some "niche-threads" like this one and I doubt that this will change anything.

I'm not particularly trying to enforce such a policy (though I _do_ think that we all need to come to a better agreement over what stable means), I'm just seeing someone who is backporting _every_ bump to stable and making sure they understand what the point of stable is and how bumps can affect users.

Semantic versioning... is a nice idea, but something indicating that it's "non-breaking" is often rather wishful thinking, because every change can introduce bugs. Even bugfixes can introduce bugs. Or at least change behaviour that a user might be sensitive to. For example (obviously I don't know a lot about Hugo, so I'm completely making this up) a user could be post-processing the output of Hugo for something where they are particularly sensitive to exact tag locations.

Or a real example - the last thing that caused _me_ embarrassing downtime was due to ubuntu deciding to add a line to the default `resolv.conf` in their stable release, which unfortunately triggered an immediate crash loop in prometheus. Bad times, man.
