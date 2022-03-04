From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: remove dependency on wireguard-go
Date: Fri, 04 Mar 2022 20:36:49 +0000
Message-ID: <160951.c1059513429@nixpkgs.nixlore.dev>
In-Reply-To: <160951@nixpkgs.nixlore.dev>
References: <160951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160951#issuecomment-1059513429
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After some reading, it seems like Darwin lacks an in-kernel implementation of wireguard (bummer), and must use a userspace implementation instead.

Yes, this was the reasoning behind my comment. But, I was unaware of the separate `wireguard-go` package - also note the [WireGuard website](https://www.wireguard.com/install/#nix-on-darwin-userspace-go-tools) currently suggests installing `wireguard-tools` for Darwin.

> I still think the Darwin-related logic shouldn't be in `wireguard-tools`, since that is kernel/platform-independent part of wireguard.

Given there's a separate package for the Go implementation, just like you I don't understand why it's referenced here. Looks like it's introduced in https://github.com/NixOS/nixpkgs/pull/40907.

In any case, if this gets merged the WireGuard website should be updated accordingly (cc @zx2c4) to mention both packages. I don't run Darwin myself, so maybe someone else might be able to explain (@sowelisuwi) ?)
