From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_testing: 6.5-rc7 -> 6.6-rc1
Date: Mon, 11 Sep 2023 15:04:28 +0000
Message-ID: <254551.c1714074239@nixpkgs.nixlore.dev>
In-Reply-To: <254551@nixpkgs.nixlore.dev>
References: <254551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254551#issuecomment-1714074239
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Three changes that might need to be revised:
1. Removal of `$out/lib/modules/${modDirVersion}/source` from `KBuild`. Currently just ignoring the failing `unlink` call.
2. `depmod` getting resolved through `PATH`, rather than a hardcoded path.
    - It might be possible to have older builds also resolve `depmod` through the path by substituting `/sbin/depmod` with just `depmod` instead of `${buildPackages.kmod}/bin/depmod`
