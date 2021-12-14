From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brscan5: 1.2.6-0 -> 1.2.7-0
Date: Tue, 14 Dec 2021 04:32:59 +0000
Message-ID: <149497.c993149739@nixpkgs.nixlore.dev>
In-Reply-To: <149497@nixpkgs.nixlore.dev>
References: <149497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149497#issuecomment-993149739
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building the whole system from this branch, I am able to obtain a valid cfg:

```bash
$ nix-build -I nixpkgs=. ./nixos -A system --arg configuration '{ boot.loader.systemd-boot.enable = true; fileSystems."/" = { label = "nixos"; fsType = "ext4"; }; nixpkgs.config.allowUnfree = true; hardware.sane.enable = true; hardware.sane.brscan5.enable = true;  hardware.sane.brscan5.netDevices = { livingRoom = { model = "ADS-1200"; nodename = "BRW0080927AFBCE"; }; }; }'

$ cat ./result/etc/opt/brother/scanner/brscan5/brsanenetdevice.cfg
DEVICE=livingRoom , "ADS-1200" , 0x4f9:0x459 , NODENAME=BRW0080927AFBCE 
```

So everything is fine with the generated configuration.
