From: "kchibisov" <kchibisov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Won't boot when root on raid0 with `boot.initrd.systemd=true`
Date: Wed, 09 Nov 2022 18:14:49 +0000
Message-ID: <199551.c1309176507@nixpkgs.nixlore.dev>
In-Reply-To: <199551@nixpkgs.nixlore.dev>
References: <199551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199551#issuecomment-1309176507
X-GitHub-Login: kchibisov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ajs124 I don't and there's no such option?

```
error: The option `boot.loader.services' does not exist. Definition values:
       - In `/etc/nixos/hosts/Zodiac/hardware.nix':
           {
             swraid = {
               enable = true;
             };
           }
(use '--show-trace' to show detailed location information)

```

There's an `boot.initrd.services.swraid.mdadmConf` which I have
set to 
```
  boot.initrd.services.swraid.mdadmConf = ''
    DEVICE /dev/nvme0n1p2 /dev/nvme1n1p1
    ARRAY /dev/md/nixos:zodiac-raid metadata=1.2 name=nixos:zodiac-raid UUID=f2eb8feb:45479c47:9291aed0:a31a629b
  '';

```

Which I got from running `mdadm --detail --scan`. Still doesn't work.

Maybe it's timing/order issue since normal initrd works without anything special.
