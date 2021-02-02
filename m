From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-language-server: 0.8.0 -> 0.9.0
Date: Tue, 02 Feb 2021 17:54:46 +0000
Message-ID: <111603.r581605978@nixpkgs.nixlore.dev>
In-Reply-To: <111603@nixpkgs.nixlore.dev>
References: <111603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111603#pullrequestreview-581605978
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hey @Lucus16,

thank you for your contribution. It’s obvious from the PR that you have put some work into it and I appreciate it. I have commented on a few details, and there is also one big thing.

Our practice here in nixpkgs is to always use the package versions out of hackage. The fact that we didn‘t do this for haskell-language-server is only caused by the fact, that hls wasn’t released to hackage at the time of the 0.8.0.0 release.
But now it is. So at this point the aim should be this:
- [ ] Remove all hls related packages from `non-hackage-packages` and remove their files.
- [ ] Use the hackage version of hls and set the cabal flags accordingly. My aim is to enable all-formaters and all-plugins.
- [ ] See if this works and overrides to dependencies were necessary. Worst case scenario: We need to provide some dependencies as non-hackage-packages, Add this point I wouldn‘t be surprised if bug reports for upstream come up.
- [ ] Urge upstream to release 0.9.0 to hackage. (There is no Haskell application in nixpkgs for which we manually maintain a newer version than the released-to-hackage one. I don‘t think we should make an exception here.)

If you don‘t care to try this I fully understand. But I would be exited if you do. My suggestion would be to leave this PR open as a fallback in case my plan doesn‘t work and try a new PR with the changes I outlined here.

I am sorry that your PR falls exactly into this transition phase, but we really should do this to have a more future-proof setup which in the end will make PRs like this completely unnecessary.
