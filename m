From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-arango: init at 7.5.1
Date: Fri, 02 Dec 2022 02:18:13 +0000
Message-ID: <193783.c1334679868@nixpkgs.nixlore.dev>
In-Reply-To: <193783@nixpkgs.nixlore.dev>
References: <193783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193783#issuecomment-1334679868
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also please squash the review commits into the init one(s).

Squashed.

> Ideally we want to force arango onto an older architecture like westmere.

Right now it defaults to haswell.

I think this client library shouldn't matter though, since it is going to be communicating with arangod over the network.  Do you think it would be enough to add one commit removing the tests so they could be resurrected in a reverting commit if the arango architecture can be made portable?

Edit: I ask because it was a PITA to figure out the reasons tests were failing, arangod invocation for preCheck, etc.
