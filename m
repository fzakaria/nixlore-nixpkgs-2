From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 111: ldns-1.7.1: 2 advisories [7.5]
Date: Mon, 21 Mar 2022 03:57:11 +0000
Message-ID: <160664.c1073460100@nixpkgs.nixlore.dev>
In-Reply-To: <160664@nixpkgs.nixlore.dev>
References: <160664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160664#issuecomment-1073460100
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we should backport/cherry-pick:

5677e477d34f45d5c12be2f39f1f5d471762b495
and
84c77b4620484c7f524ecc5e1acebec0128de5ed

Searching, I don't see any fallout from these changes, but that's a weak indicator and I should go to bed :).

The [ChangeLog](https://github.com/NLnetLabs/ldns/blob/1.8.1/Changelog) for 1.8.1 and 1.8.0 don't mention any cause for concern or incompatibility.

I think it's safe to pick these, assuming the build-test works :+1: (just to be sure).

I'm not sure, apologies, the protocol for doing this, does anyone know mind helping with this? (PR to 21.11? bots to do the pick work?).  Otherwise I'll get to it soon after looking around for how that's done or who I bother.

EDIT: found the information.  I tried labeling the first PR but it didn't trigger the bot in the time I waited (not long), and seems better to do the two upgrades together anyway, so just made the PR directly (see below).
