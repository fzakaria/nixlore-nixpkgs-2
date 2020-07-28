From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bitcoind: change to multi-instance + add tests
Date: Tue, 28 Jul 2020 21:29:56 +0000
Message-ID: <93700.c665293697@nixpkgs.nixlore.dev>
In-Reply-To: <93700@nixpkgs.nixlore.dev>
References: <93700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93700#issuecomment-665293697
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This changes the bitcoind data directory, correct? That means that if there's already a running instance which is using `/var/lib/bitcoind/` as the data directory, this change would ignore that and bitcoind would start doing an initial sync.

There's also the issue of changing the bitcoind user, since existing files would be owned by the original bitcoind user.

You may need to use NixOS `stateVersion` (and accompaning release notes) to prevent this change from applying automatically to users which already run bitcoind.
