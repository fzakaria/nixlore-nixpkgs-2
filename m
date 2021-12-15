From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: new option unsafeDisableVersionCheck
Date: Wed, 15 Dec 2021 17:25:38 +0000
Message-ID: <150580.c995005194@nixpkgs.nixlore.dev>
In-Reply-To: <150580@nixpkgs.nixlore.dev>
References: <150580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150580#issuecomment-995005194
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not quite understanding why we are trying to patronize users. If they make a decision after reading a warning, it's their choice. I would be personally happier if we could unify merge this into the enableUnstable option, but I can also live with having to add an `unsafeDisableVersionCheck` options if that makes it scarier. But I don't think this will solve all kernel compatibility issues we might face because sometimes fixes are only available in master or in zfs pull requests. More in my rant below:

Rant about current zfsUnstable
For me personally, zfsUnstable is not very useful anymore if we don't pull in compatibility patches or switch to commits on master to maintain kernel compatibility like we used to do when added zfsUnstable back than. I might start maintaining my own zfs unstable flake. The enableUnstable option also used to carry this warning the whole time:
```
 Enabling this option will install a development version of ZFS on Linux. The version will have already passed an extensive test
 suite, but it is more likely to hit an undiscovered bug compared to running a released version of ZFS on Linux.
```
So it was never meant to be limited to released versions until recently. I feel like there also seems to be a misunderstand how the internal kernel API work in Linux in general: When internal linux kernel API change their semantics, kernel developers also try to intentionally break the API, to catch all instances that needs an update. Once you migrated to the new API, you are mostly safe. That being said, zfs also has a big test suite that should find most of the remaining bugs, which means one can cherry-pick fixes also commits from master regarding kernel compatibility.
