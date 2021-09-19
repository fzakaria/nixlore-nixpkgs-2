From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/lock-kernel-modules: use `udevadm settle`"
Date: Sun, 19 Sep 2021 08:55:05 +0000
Message-ID: <138473.c922439374@nixpkgs.nixlore.dev>
In-Reply-To: <138473@nixpkgs.nixlore.dev>
References: <138473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138473#issuecomment-922439374
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the problem is that I had to move `defaultUnit` (multi-user.target) from `after` to `before` to make the `nixosTests.hardened` test pass. Without this the kernel would lock too late.

Doing what you suggest will fix the networking, but more things will still break, probably.
