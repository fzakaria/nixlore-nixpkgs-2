From: "jahkeup" <jahkeup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS fails to build with latest kernel
Date: Wed, 01 Jul 2020 17:35:21 +0000
Message-ID: <91509.c652554492@nixpkgs.nixlore.dev>
In-Reply-To: <91509@nixpkgs.nixlore.dev>
References: <91509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91509#issuecomment-652554492
X-GitHub-Login: jahkeup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there's a [check which was updated just prior to the zfs release](https://github.com/openzfs/zfs/commit/e6142ac0f28891a0ef3de366a45bb857a17ee25a) which is why we're seeing this message ([see `zfs-0.8.4` commit log](https://github.com/openzfs/zfs/commits/zfs-0.8.4)).

I suspect we could patch the check to unblock (re)builds after confirming compatibility and stability.
