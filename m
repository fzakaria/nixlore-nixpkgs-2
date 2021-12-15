From: "rien" <rien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: new option unsafeDisableVersionCheck
Date: Wed, 15 Dec 2021 09:34:19 +0000
Message-ID: <150580.c994574018@nixpkgs.nixlore.dev>
In-Reply-To: <150580@nixpkgs.nixlore.dev>
References: <150580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150580#issuecomment-994574018
X-GitHub-Login: rien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I very much appreciate the time and effort you've put into this, I would suggest not adding the option introduced by this PR:
- Adding a warning that will likely be permanent for those users, does not feel like a good practice since users will tend to ignore warnings after a while.
- Users wanting to disable the zfs version check are likely able to produce the snippet you posted in #150517: 
```nix
{
  boot.kernelPackages = linuxPackages_5_15.extend (final: prev: {
    zfs = prev.zfs.overrideAttrs (_: { meta.broken = false; });
  });
}
```
The ZFS module is indeed complex, so it makes sense to move this complexity to the side of the users who know what they are doing.

I will personally not use this option (mainly because of the warning), but if others would then you should not let me stop you.
