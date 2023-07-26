From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: stable supports up to Linux 6.4
Date: Wed, 26 Jul 2023 22:58:07 +0000
Message-ID: <245561.c1652652698@nixpkgs.nixlore.dev>
In-Reply-To: <245561@nixpkgs.nixlore.dev>
References: <245561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245561#issuecomment-1652652698
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all: really appreciate the effort of trying to avoid stepping zfs compat backwards. Thanks!

That said, I _am_ slightly concerned about deviating from upstreams' stability guarantees. According to [this comment](https://github.com/openzfs/zfs/issues/14024#issuecomment-1292633207) from a ZFS developer:

> The version in the META file represents latest kernel which we have tested. Fast moving downstream distributions, and end users building from source, are always welcome to perform their own testing and bump that max version as they see fit. What we want to avoid is misleading anyone about what has, and has not, been tested by the developers.

I don't think we can match the same level of testing, or can we? Filesystem bugs are danger zone™

Personally, I'd prefer keeping EOL kernels around until zfs formally catches up, but that touches on another (controversial) debate..
