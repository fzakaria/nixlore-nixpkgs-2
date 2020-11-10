From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "lvm2-activation-generator: lvmconfig failed" displayed during boot etc.
Date: Tue, 10 Nov 2020 16:16:49 +0000
Message-ID: <103188.c724806909@nixpkgs.nixlore.dev>
In-Reply-To: <103188@nixpkgs.nixlore.dev>
References: <103188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103188#issuecomment-724806909
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, so this was most likely caused by 1a1e7237de905ecbc990d17af8ff87a667aa312c, which combined with the rest of #93024 leads to systemd being aware of lvm2 things. lvm2 was already in `services.udev.packages` and `environment.systemPackages` for anything that's not a container, before this, but now it's also in `systemd.packages`.

As for why this happens, it looks like it's [this line of code](https://github.com/lvmteam/lvm2/blob/8fbaa6d9a5dd738a566906a23f5bbe901d80a9d2/scripts/generator-internals.c#L216), which fails when `lvmconfig --type full` does not return what it expects. Since we do not install the default lvm config, it fails like so:
```
  Cannot clone NULL config node.
  Failed to clone current config tree.
```

The easiest solution to this is probably to install the default config file to `/etc`. There is a problem with that though.
If we use `environment.etc."lvm/lvm.conf".source`, we cannot use `.text` anymore to append any settings. We also cannot "copy" the defaults into `.text` e.g. with `readFile`, because that would be import from derivation.

So the remaining option is to simply set some default settings, which also kind of sucks, because then we need to track upstream on those, but it's probably our best option.

If you have any other/better ideas, I'd gladly go for those, but if nobody does, I'll go with specifying some defaults, in a few days.
