From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] setup.sh: verify that `find` is from findutils
Date: Wed, 15 Jun 2022 19:14:32 +0000
Message-ID: <177693.c1156832767@nixpkgs.nixlore.dev>
In-Reply-To: <177693@nixpkgs.nixlore.dev>
References: <177693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177693#issuecomment-1156832767
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, I thought it was abuild that was expecting find with printf

It's the `-execdir` that `busybox find` doesn't like.

> And I agree we don't want conflicting binaries in stdemv regardless.

I am certainly on board with using the minimum features needed for the task, so I'm switching this to `-exec`.  But yeah in general I hope this isn't seen as encouraging people to expect that nixpkgs will work effortlessly if they swap out pieces of `stdenv` for alternatives with different feature sets.  Like say the OpenBSD userspace versions of all our GNU tools... that would definitely break a lot of stuff.
