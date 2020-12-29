From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] haskellPackages.servant: stop building documentation
Date: Tue, 29 Dec 2020 03:08:26 +0000
Message-ID: <107858.c751930363@nixpkgs.nixlore.dev>
In-Reply-To: <107858@nixpkgs.nixlore.dev>
References: <107858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107858#issuecomment-751930363
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's my arguments for completely removing this documentation (as opposed to continuing to bump the documentation hash):

1. The documentation hash has to be bumped every time a new version of servant comes out.  In the past various people have done this.  From looking through the git history, it appears that @Profpatsch added this documentation generation, and it has subsequently been bumped by @peti, @Izorkin, and @basvandijk, 

    However, after a new servant release, it appears that this hash goes quite a long time without being fixed.  There doesn't appear to be anybody actively maintaining this.  Over the past few years, this hash appears to be broken significantly longer than it has actually been working.

2. If you enable the binary cache, you often don't realize this isn't working (because you get the documentation from the binary cache), but in that case you often get documentation from an _old_ version of Servant.  Given that the Servant API still occasionally has big changes, I imagine it would be quite confusing to get old documentation.

Given that there doesn't seem to be anyone actively keeping up with bumping this hash after every Servant release, and that having old documentation can be very confusing, I think it would be better to just completely remove the documentation generation as I have done in this PR.

----------------------------------------------------------

If someone does feel strongly about providing this documentation from nixpkgs, I'd suggest creating a separate derivation that just contains the documentation.  This could be maintained separately from `haskellPackages.servant`.
