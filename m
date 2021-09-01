From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "zfsUnstable: 2.1.0 -> unstable-2021-08-30"
Date: Wed, 01 Sep 2021 00:07:36 +0000
Message-ID: <136340.c909747253@nixpkgs.nixlore.dev>
In-Reply-To: <136340@nixpkgs.nixlore.dev>
References: <136340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136340#issuecomment-909747253
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also don't think we have ever bumped zfsUnstable to a non-release and non-rc version.

Sure we have, you just need to go a bit further back in history:
https://github.com/zhaofengli/nixpkgs/commits/0046ed37e1ed4010c68f9d1562853b63318f89a0?after=0046ed37e1ed4010c68f9d1562853b63318f89a0+69&branch=0046ed37e1ed4010c68f9d1562853b63318f89a0&path%5B%5D=pkgs&path%5B%5D=os-specific&path%5B%5D=linux&path%5B%5D=zfs&path%5B%5D=default.nix

> However, this specific version fails the test suite.

At the time of creating the PR that commit is what the upstream HEAD was at. 
Given that the only diff between https://github.com/openzfs/zfs/commit/b1a1c64313c1cb2450b5fb6c3befe5c9e72a0b3e where the tests pass and https://github.com/openzfs/zfs/commit/3b89d9518df2c7fd747e349873a3d4d498beb20e where they don't is only applicable on FreeBSD I chalked that up to a flaky test suite.

> Therefore we should revert this before it hits a channel.

The current state of the channel is one where zfs is broken with `linuxPackages_latest`. Hardly an ideal scenario.
