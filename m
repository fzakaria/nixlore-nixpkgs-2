From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages: update many web3 packages
Date: Mon, 03 Jul 2023 15:01:34 +0000
Message-ID: <240007.c1618558285@nixpkgs.nixlore.dev>
In-Reply-To: <240007@nixpkgs.nixlore.dev>
References: <240007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240007#issuecomment-1618558285
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A bit filtering of the failed projects suggests:

```
python311Packages.autobahn
python311Packages.channels
python311Packages.channels-redis
python311Packages.daphne
python311Packages.labgrid
python311Packages.magic-wormhole
python311Packages.magic-wormhole-mailbox-server
python311Packages.magic-wormhole-transit-relay
python311Packages.py-eth-sig-utils
python311Packages.strawberry-graphql

```

A fairly short list.

The failure are most likely very common, it's a "api" change, e.g.:

```
$ nix build .#python311Packages.channels
...
       >     from eth_abi import encode_single, encode_abi
       > ImportError: cannot import name 'encode_single' from 'eth_abi' (/nix/store/6ky7bj25disfi0kqm7v0ppicjjwdp3bv-python3.11-eth-abi-4.1.0/lib/python3.11/site-packages/eth_abi/__init__.py)

```
