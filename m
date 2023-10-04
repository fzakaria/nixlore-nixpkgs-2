From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.linuxBuilder: Allow specifying different guest architectures
Date: Wed, 04 Oct 2023 16:07:21 +0000
Message-ID: <258502.c1747218375@nixpkgs.nixlore.dev>
In-Reply-To: <258502@nixpkgs.nixlore.dev>
References: <258502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258502#issuecomment-1747218375
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure performance is acceptable when the architecture is different? IIRC `tart` + Rosetta would be best for running `x86_64-linux` on `aarch64-darwin`.

Assuming it is, could you add an attribute like `linux-builder-intel` with the overrides pre-applied?
That will take care of caching the default system configuration on cache.nixos.org and it makes it easy to use, because to be fair - while my suggestion makes things simpler, it doesn't really make it easier.
