From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: remove dependency on wireguard-go
Date: Fri, 04 Mar 2022 19:46:17 +0000
Message-ID: <160951.r900641100@nixpkgs.nixlore.dev>
In-Reply-To: <160951@nixpkgs.nixlore.dev>
References: <160951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160951#pullrequestreview-900641100
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Alternatively, could we just make this not depend on wireguard-go ever, at all? It doesn't need that.

The block is guarded by `lib.optionalString stdenv.isDarwin` and thus meant for Wireguard on OS X..

@a-m-joseph How does this affect your cross builds? It shouldn't require Go if you're cross compiling for MIPS (unless you're somehow building on Darwin and `stdenv.isDarwin` incorrectly matches `Platform`?

As it stands it looks like the only thing this will do is break WireGuard support on Darwin?
