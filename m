From: "archseer" <archseer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kernel: Switch to ZSTD compression & manual-config.nix improvements
Date: Sat, 12 Dec 2020 05:00:37 +0000
Message-ID: <105777.c743703636@nixpkgs.nixlore.dev>
In-Reply-To: <105777@nixpkgs.nixlore.dev>
References: <105777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105777#issuecomment-743703636
X-GitHub-Login: archseer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's a good way to change the `boot.initrd.compressor` depending on the kernel version?

Would this work?

```
default = (if `lib.versionOlder kernel.version "5.9" then "gzip -9n" else "${lib.getBin pkgs.zstd}/bin/zstd")
```

 I'm not too familiar with nixpkgs so I don't understand if that's evaluated late enough.
