From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] writers: add writeRust and deduplicate binary stripping
Date: Tue, 12 Jan 2021 17:50:00 +0000
Message-ID: <109050.c758829254@nixpkgs.nixlore.dev>
In-Reply-To: <109050@nixpkgs.nixlore.dev>
References: <109050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109050#issuecomment-758829254
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve been using these rust writers with some success: 
https://cs.tvl.fyi/depot@1261616bff04b6a5cb966778da8a336245c08979/-/blob/users/Profpatsch/writers/default.nix#L75-112

They are just wrappers around `buildRustPackage`, which has the advantage that they can use anything created by `buildRustPackage` as a dependency, e.g. see the tests in https://cs.tvl.fyi/depot@1261616bff04b6a5cb966778da8a336245c08979/-/blob/users/Profpatsch/writers/tests.nix
