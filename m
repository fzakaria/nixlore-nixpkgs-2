From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] ipfs: refactor {0.6, 0.7} -> 0.7
Date: Mon, 02 Nov 2020 20:32:02 +0000
Message-ID: <102400.c720708036@nixpkgs.nixlore.dev>
In-Reply-To: <102400@nixpkgs.nixlore.dev>
References: <102400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102400#issuecomment-720708036
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can be breaking, yet important fixes are not backported

Yes, that is also the main issue I have with maintiaing several releases on a release branch when it is not done so on the master branch.

> We do not yet retroactively apply fixes to older releases (no Long Term Support releases for now), which means that we always recommend users to update to the latest, whenever possible.

So I went looking for changes ( https://github.com/ipfs/go-ipfs/compare/v0.6.0...v0.7.0 ) in particular:

- https://github.com/ipfs/go-ipfs/commit/e925313d6cef2a98115bacac5ddb500090947dca fixes a race condition: https://github.com/libp2p/go-libp2p-kad-dht/compare/v0.8.0...v0.8.1
- https://github.com/ipfs/go-ipfs/pull/7397 fixes https://github.com/ipfs/go-ipfs/issues/7378
- https://github.com/ipfs/go-ipfs/commit/086ea338276ed10be837af05ed786a1f8292f29b fixes race conditions on peerstore: https://github.com/libp2p/go-libp2p-peerstore/compare/v0.2.4...v0.2.6 and a deadlock on go-yamux: https://github.com/libp2p/go-yamux/compare/v1.3.5...v1.3.7
- https://github.com/ipfs/go-ipfs/pull/7549 fixes an IPNS issue

Those changes aren't getting backported to the 0.6.z release series and per their comment it is unlikely that a 0.6.1 release would happen. It is possible to upgrade the nixos-20.09 IPFS release from 0.6.0 to 0.7.0.
