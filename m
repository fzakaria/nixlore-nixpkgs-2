From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: remove dependency to utillinuxMinimal
Date: Sun, 06 Sep 2020 16:54:19 +0000
Message-ID: <97294.c687840477@nixpkgs.nixlore.dev>
In-Reply-To: <97294@nixpkgs.nixlore.dev>
References: <97294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97294#issuecomment-687840477
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran some kernel builds:

```
nix-build -A linux_4_4 -A linux_4_9 -A linux_4_14 -A linux_4_19 -A linux_5_4 -A linux_5_7 -A linux_5_8 --keep-going
```

Which succeeded on master.

I cherry-picked in your commit, and the following failed:

```
error: build of '/nix/store/4ddp22vh6gmwq2zqq19qaybicbpshvx8-linux-5.8.6.drv', '/nix/store/hl05awby1s71pb4655rn7y7m90c6h0sw-linux-5.4.62.drv', '/nix/store/vcw0hg26y2qmdz7g5d1vbxnw9575d0xr-linux-4.19.143.drv' failed
```

I assume some utillinux is indeed necessary for some kernel versions. We can't drop it unconditionally.
