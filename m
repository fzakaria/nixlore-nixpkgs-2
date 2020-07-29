From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/bitcoind: change to multi-instance + add tests
Date: Wed, 29 Jul 2020 09:39:21 +0000
Message-ID: <93700.c665557200@nixpkgs.nixlore.dev>
In-Reply-To: <93700@nixpkgs.nixlore.dev>
References: <93700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93700#issuecomment-665557200
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This changes the bitcoind data directory, correct? That means that if there's already a running instance which is using `/var/lib/bitcoind/` as the data directory, this change would ignore that and bitcoind would start doing an initial sync.
> 
> There's also the issue of changing the bitcoind user, since existing files would be owned by the original bitcoind user.
> 
The directory and user may/will change by default, but you have the option to set them manually to the original (desired) values. However, you are absolutely right and I should mention this in the release notes (incompatibility section).

> You may need to use NixOS `stateVersion` (and accompaning release notes) to prevent this change from applying automatically to users which already run bitcoind.

Since it is a breaking change it will not automatically change, however, I definitely need to add the points you mention in the release notes.
