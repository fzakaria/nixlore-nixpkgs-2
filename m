From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnupg: 2.2.27 -> 2.3.3
Date: Thu, 11 Nov 2021 00:53:45 +0000
Message-ID: <145434.c965895345@nixpkgs.nixlore.dev>
In-Reply-To: <145434@nixpkgs.nixlore.dev>
References: <145434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145434#issuecomment-965895345
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For folks at home. you can:
1. Use home-manager
2. Override the programs.gnupg.package to be this one.
3. PROPERLY KILL AND RESTART GPG (<= if you get pinentry issues, you likely didn't do this correctly and gpg-agent got started automatically, incorrectly).

Then you'll see that gpg-agent is 2.3.3 and gpg --version the same. Then you can test whatever scenarios.

I think many folks will find their Yubikeys don't work unless they either disable ccid, or enable gpgSmartcard rules per my other PR. A bunch of Nix stupidly proving out these scenarios is available here for review: https://github.com/cole-mickens/nixcfg/blob/80e7391cfc434d0642a1c47edc736ff831887a04/mixins/gpg-agent.nix

(In there you'll see how I'm testing this PR fairly directly, and the steps I've gone through to validate how/why gpg 2.3 affects yubikeys)
