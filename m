From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Shebangs of some perl packages have several duplicates
Date: Fri, 19 Feb 2021 20:57:31 +0000
Message-ID: <113330.c782346039@nixpkgs.nixlore.dev>
In-Reply-To: <113330@nixpkgs.nixlore.dev>
References: <113330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113330#issuecomment-782346039
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But the problem is deeper: by the time `builder.sh` is called, `PERL5LIB` already contains 5 copies of `perl-5.32.0/lib/perl5/site_perl`. Maybe `addPerlLibPath` is being called too many times?

I suppose it is natural for "env hooks" to be called several times. Perhaps it is the `addToSearchPath` that should be performing deduplication instead.

> I can submit the PR patching `builder.sh`, which is a reasonable workaround I guess, but it will cause a substantial rebuild. Should I go ahead?

Substantial rebuilds are not an issue. Just make sure to submit your PR against the "staging" branch.
