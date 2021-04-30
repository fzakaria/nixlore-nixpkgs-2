From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell infrastructure: moving forward without peti
Date: Fri, 30 Apr 2021 21:47:10 +0000
Message-ID: <121140.c830418666@nixpkgs.nixlore.dev>
In-Reply-To: <121140@nixpkgs.nixlore.dev>
References: <121140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121140#issuecomment-830418666
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the discussion we had in the stream today @sternenseemann and I had two ideas, that would be nice and probably not difficult to implement soon. I don‘t expect a discussion here, but I wanted to record them.

1. Let's couple the hackage version we use to the all-cabal-hashes we pin in nixpkgs.
2. Let's have a github action that regenerates hackage-packages.nix after every push to haskell-updates (if there are changes).

Other things off note from the stream today:
* haskell-updates on hydra just needs one file from peti/ci. We can just move that file to nixpkgs when we feel like it and then just once someone needs to redirect the hydra job to the new config file.
* peti claims that anyone with a hackage login can update that csv as shown above.
* peti stopped the cronjob doing the nightly updates. It was a very simple cronjob. If we want it again it would be trivial to setup e.g. by me but probably a github action would be better.
