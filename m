From: "byrongibson" <byrongibson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos rebuild fails with "No space left on device"
Date: Wed, 13 Oct 2021 20:49:46 +0000
Message-ID: <141417.c942709605@nixpkgs.nixlore.dev>
In-Reply-To: <141417@nixpkgs.nixlore.dev>
References: <141417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141417#issuecomment-942709605
X-GitHub-Login: byrongibson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Glad you got it working.  Regarding `/build`, if you let `nixos-rebuild` handle it, it will mount it under `/`.  If `/` is on disk or tmpfs, so will `/build` be.

In my case, the problem was `nixos-rebuild` was mounting `/build` to a 2GB tmpfs `/`, which didn't have enough memory for both root and /build.  Mounting it manually to larger tmpfs partition fixed that.  Should work the same regardless whether it's in tmpfs or on disk.

If you manually create `/build` first, `nixos-rebuild` will use that one, so you can specify where it is mounted and what size is allocated.
