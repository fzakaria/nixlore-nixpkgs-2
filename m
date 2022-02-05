From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sharness: use resholvePackage
Date: Sat, 05 Feb 2022 22:20:40 +0000
Message-ID: <157645.c1030708284@nixpkgs.nixlore.dev>
In-Reply-To: <157645@nixpkgs.nixlore.dev>
References: <157645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157645#issuecomment-1030708284
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made some progress on this, but the general case is in a bit of a blindspot for both resholve and resholve's Nix API and it's giving my current approach a pretty strong square-peg/round-hole vibe. I already have at least one planned feature that will hopefully make this a little easier, so I think it's best to put this one on hold until it can work ergonomically.

Do you have any preference on whether I leave the draft open or not (I suspect the time will be best measured in months)?

In either case, I want to document a few things that popped up along the way (for you, a future version of myself, or other travellers who find this later...):
- I was looking through the sharness repo for more info on the history of the feature and found [this comment on the original PR](https://github.com/chriscool/sharness/pull/33#issuecomment-134600636) suggesting that the same feature probably could've been implemented outside of sharness.sh in a script that sourced both it and any extensions. 
- I emailed both of the correspondents and the PR author agreed that it could be done that way (Christian hasn't responded as of this writing).
    - Also got a comment on usage that might help:
        > BTW, the way we use this is to share a `flux-sharness.sh` library and other similar extensions among projects in the "flux-framework" organization, e.g.
        > 
        > https://github.com/flux-framework/flux-core/tree/master/t/sharness.d

- I took a swing at implementing this for the resholve approach and got pretty close. Since I already have all of the pieces, I went ahead and extracted a very-WIP (but working) version of what this might look like without resholve in case you're interested in using it: https://github.com/abathur/nixpkgs/commit/27d5923d9ed72c690edc7a09591927c089d12f95. I'm not sure it's worth the breaking API change if the package is in use, but one advantage is that extension changes shouldn't entail a re-build/-test of sharness itself.
- I noticed that there's a recent-ish discussion on extensions in https://github.com/chriscool/sharness/issues/103, so it might either affect what we should do on this end, or it might make sense to participate on the other.
