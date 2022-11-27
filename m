From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Sun, 27 Nov 2022 19:23:21 +0000
Message-ID: <201859.c1328321554@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1328321554
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > There are several important ones there; Apache Cassandra, Gradle 5 & 6, jdk11/openjdk11, mongodb, pypy 3 (all 3.y).
> 
> I already patched dozens of packages over the course of the last few days. Why don't you go ahead and patch the few that you find important?

We can definitively do this, but this will take some time. This change should stay at unstable at least for a few weeks to allow folks to fix the packages that they care about. Preferably with an issue to track all the broken packages (that is, if this doesn't exist already).

We could later decide to backport this change+all the fixes to 22.11, but I still find this really risk. It is not like those vulnerabilities are new. Also, AFAIK most of the packages that we have right now are using Python 2.7 for build purposes and not during runtime.

Edit: to be clear, my vote is to not backport this to 22.11, because it is a big change and we are really close to the release. If we decide to backport it, I would at least do this once it lands in unstable for a few weeks at least.
