From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [staging regression] python3Packages.afdko: build failure:
Date: Tue, 12 Oct 2021 22:39:37 +0000
Message-ID: <141423.c941690553@nixpkgs.nixlore.dev>
In-Reply-To: <141423@nixpkgs.nixlore.dev>
References: <141423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141423#issuecomment-941690553
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is due to 3cb48a9e4f42aa911b4d4f3e02d6b7e03688b855. As mentioned in #140650, afdko's test suite has a hard requirement for `ufonormalizer` 0.6.0 atm, although it would probably fine to upgrade (if we disable the offending test).

cc @mweinelt 

As a side note, I think we should merge #140650 into staging, I think it's ready, I would've liked to test it on darwin, but seems like this is an impossibility atm, given the state of Hydra (I tried to do the world rebuild myself, but ran out of disk space while compiling `rustc`…).
