From: "lostnet" <lostnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] couchdb3: 3.2.1 -> 3.2.2
Date: Sat, 30 Apr 2022 10:06:52 +0000
Message-ID: <170999.c1113961917@nixpkgs.nixlore.dev>
In-Reply-To: <170999@nixpkgs.nixlore.dev>
References: <170999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170999#issuecomment-1113961917
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a monthly history of security releases for spidermonkey ESR where 78 is now about 6 months behind, 21.11's 91 is 1 month behind (https://github.com/NixOS/nixpkgs/pull/167860). There seems to be some debate as to whether the logic of the warning in https://packages.debian.org/stable/libs/libmozjs-78-0 applies to couchdb. (Users in couchdb can have access to the query server which would let them hunt in history for an exploit that grants them access to privileges of the couchdb unix user, so this is somewhere between limiting use to trusted unix users and giving access to fully anonymous drive-by attacks.)

Since JS is designed with a strong focus on backward compatibility it is rare for anything in the runtime the user sees to break by updating. Of course if one put in newer syntax than supported in 78 and relied on it failing then it succeeding is a change in behavior, etc.
