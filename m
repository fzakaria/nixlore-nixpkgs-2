From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.combine: split static $TEXMFDIST into a separate derivation
Date: Fri, 16 Apr 2021 07:32:59 +0000
Message-ID: <119362.c820979780@nixpkgs.nixlore.dev>
In-Reply-To: <119362@nixpkgs.nixlore.dev>
References: <119362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119362#issuecomment-820979780
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder, how is this different from `paths = pkgList.all`?

We need the `extraPrefix = "/share/texmf"` line somewhere. Currently, the run files are unpacked directly into `$out`, so they need to be relocated before being combined with the rest.

I thought of (and implemented, actually) changing the unpack phase of the packages, but it was a lot of work and I didn't really see any benefit. It would even break texlive for the the users who combine their own packages.

Moving towards a "split" output model doesn't seem that bad either, if we could e.g. generate the `ls-R` directly into `-tex` we would uncouple the packages from the binaries. But I digress – I was really going for a minimal robust fix here.
