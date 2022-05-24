From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.twisted: remove dropin.cache files
Date: Tue, 24 May 2022 18:38:52 +0000
Message-ID: <174239.c1136306416@nixpkgs.nixlore.dev>
In-Reply-To: <174239@nixpkgs.nixlore.dev>
References: <174239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174239#issuecomment-1136306416
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How important is that cache in terms of performance? Are we loosing seconds or a few ms? Does it actually matter when people run magic-wormhole or just for the tests? Can we make the hook so that it only runs in the final env? Would it make sense to invest time into building a hook which combines the different caches from different files which we before separated?

Something like:
- move the dropin cache in postFixup to a location containing pname
- combine them in the env again into one
