From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.haskell-language-server: 027fq67 -> 15hyscf
Date: Sat, 12 Dec 2020 11:06:01 +0000
Message-ID: <106705.c743739857@nixpkgs.nixlore.dev>
In-Reply-To: <106705@nixpkgs.nixlore.dev>
References: <106705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106705#issuecomment-743739857
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all thank you very much for your work. I really appreciate it.

The problem here is this:

It is my understanding, that it is the aim of nixpkgs to primarily support released packages. In special cases we can also bump versions to unreleased versions, but for that we need a good reason. Such as

* upstream does not do releases
* upstream takes to long for a release which
  * contains a critical bug fix,
  * is necessary to keep the program compatible with the rest of the internet or nixpkgs.
 * etc.

hls has a healthy monthly release cycle and the current version of hls seems fine. So unless you can give me a good reason I don‘t think we should bump it randomly in between.

That being said,
1. your changes to the update script are most welcome and we should definitely keep them.
2. the last hls release was on 2020-11-11, our next merge into master will be at the earliest next friday, so it's quite likely we'll see a release before then.

So my suggestion is:
* Let's keep this PR around.
* I‘d be in favor of removing the brittany override
* Prepare this for the release
* Update it once the release lands and then merge it.

Alternatively I wouldn’t mind merging this earlier and have it tested by hydra for good measure. But for that I‘d wait at least for some live sign in the #haskell-ide-engine channel, that they intend to do an update very soon.
