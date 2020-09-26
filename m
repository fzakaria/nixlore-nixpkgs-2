From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] freecad: 0.18.4 -> unstable-2020-09-25
Date: Sat, 26 Sep 2020 13:50:25 +0000
Message-ID: <98845.c699498070@nixpkgs.nixlore.dev>
In-Reply-To: <98845@nixpkgs.nixlore.dev>
References: <98845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98845#issuecomment-699498070
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair warning, you're likely you be asked to squash these commits.  The general rule is one commit per PR.

We may also want to have a conversation about directly tracking their master.

My concern is two-fold:
1. If a user includes freecad in their systemPackages and one day it ceases to compile due to say, a change in dependencies or their buildsystem then those users stuck with a system that won't build or, if they remove it - no way to install freecad until it is updated.
2. It's going to make caching near-useless.

I suggest instead of tracking master directly, specify a hash and version it with the date.

For example, the current would have a rev of 7616153b3c31ace006169cdc2fdafab484498858, and a version of "unstable-2020-09-25".

Does that make sense?
