From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [SOLVED] mirroredBoots with / on tmpfs build error: Failed to get blkid info (returned 512) for / on tmpfs at /nix/store/<hash>-install-grub.pl line 202
Date: Sat, 10 Jun 2023 23:37:24 +0000
Message-ID: <130125.c1585861077@nixpkgs.nixlore.dev>
In-Reply-To: <130125@nixpkgs.nixlore.dev>
References: <130125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130125#issuecomment-1585861077
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might have to do with the fact that you are specifying both `boot.grub.device` and `boot.grub.mirroredBoots.*.devices`. Remove the former.

Here is an excerpt from a nice well-behaved config I used just yesterday:
```
  boot = {
    loader.grub.enable = true;
    loader.grub.mirroredBoots = [{
      path = "/nix/boot";
      devices = [ "/dev/vda" ];
    }];
  };
```
