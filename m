From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: 0.8.4 -> 2.0.0-rc1
Date: Fri, 28 Aug 2020 20:08:49 +0000
Message-ID: <96432.c683125581@nixpkgs.nixlore.dev>
In-Reply-To: <96432@nixpkgs.nixlore.dev>
References: <96432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96432#issuecomment-683125581
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Same issue as from my post before. Nothing's changed; however, I forgot to mention I'm on NixOS 20.09, if that makes a difference.

you would need to check out the branch, update your configuration.nix to use the `zfsUnstable` package.
```
  boot.zfs.enableUnstable = true;
```

Then you would need to do a `nixos-rebuild boot -I nixpkgs=/path/to/nixpkgs` to then create a new generation pulling in changes from this PR

EDIT:
Then you would need to reboot and select the new generation
