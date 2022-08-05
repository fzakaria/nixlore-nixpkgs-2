From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grpc: 1.47.0 -> 1.48.0
Date: Fri, 05 Aug 2022 09:30:43 +0000
Message-ID: <182157.c1206245535@nixpkgs.nixlore.dev>
In-Reply-To: <182157@nixpkgs.nixlore.dev>
References: <182157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182157#issuecomment-1206245535
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all we should consider adding arrow-cpp to passthru tests of grpc if it easily breaks by updates and is an important consumer.

Also the changelog does not mention any breaking changes I could find.

> Could you submit a fix for arrow-cpp or revert this PR?

First of all: We are not going to start to hastily revert update because of single downstream failures. The fallout must be big/catastrophically or fixes require unjustifiable amounts of work on our side. If we can fix it by adding a patch from upstream then this is the preferred solution. In any way we should consider multiple solutions before reverting. If that means a package does not build for 5 days then so be it, that's okay and we will manage. master is not a branch where no (temporary) breakages are allowed to exist.

When updating packages that are dependencies of many other packages then we must be careful if there are breaking changes. If we notice those early we should already include fixes in the update PR. If we notice those later we should do follow ups. If we immediately notice that the fallout is very big than a revert can be considered especially if the update is not very important. 

But it is not your responsibility to fix **all** (last percent(s)) downstream packages. Otherwise no one could or would want to maintain core packages because it also draws in partly maintenance of 100 or sometimes 1000 downstream packages.
