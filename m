From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obb: init at 0.0.1
Date: Wed, 05 Jan 2022 00:19:07 +0000
Message-ID: <153496.c1005272696@nixpkgs.nixlore.dev>
In-Reply-To: <153496@nixpkgs.nixlore.dev>
References: <153496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153496#issuecomment-1005272696
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some things I didn't have a chance to review since the last changes. `src` should be fetchFromGitHub now that we aren't downloading a binary release.

Sure, this is something that I didn't consider. Can be fixed later though, and it is a minor issue.

> I disagree with moving the tests, the `passthru.tests` exists for a reason and many derivations rely on themselves (note that it's not a circular dependency). Although there is a case to be made that being forced to create a $out file makes things more ugly and unnecessarily complicated. I didn't have a chance to see for my own why 0.0.1 wouldn't work with testVersion.

What is the issue with `installCheckPhase` though? Legit question since I never saw any reviewer implicating with its usage.

Also, I know about `passthru.tests`, however AFAIK they're mostly used for when you have a test in `nixos/tests` and you want to also run those tests when the package is updated. Not really the case here though.
