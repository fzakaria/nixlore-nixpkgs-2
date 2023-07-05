From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages: update many web3 packages
Date: Wed, 05 Jul 2023 15:50:45 +0000
Message-ID: <240007.c1622038374@nixpkgs.nixlore.dev>
In-Reply-To: <240007@nixpkgs.nixlore.dev>
References: <240007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240007#issuecomment-1622038374
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I did a bit digging, and here is my findings:

* The main culprit is the dead project `python311Packages.py-eth-sig-utils`
  * ->  it breaks the `python311Packages.autobahn` package (providing some sort of testing framework but unfortunately having a dependency of py-eth-sig-utils` apparently due to some crypto-era zombie project influence.
    * -> then it breaks these pakcages that uses it for testing:
      * -> `python311Packages.channels` & `python311Packages.channels-redis`
      * -> `python311Packages.daphne`
      * -> `python311Packages.labgrid`
      * -> `python311Packages.magic-wormhole` & two more `python311Packages.magic-wormhole-*`
      * -> `python311Packages.strawberry-graphql`
