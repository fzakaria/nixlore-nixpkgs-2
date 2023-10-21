From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernelPackages.nct6687d: init at unstable-2023-09-22
Date: Sat, 21 Oct 2023 18:38:05 +0000
Message-ID: <258397.c1773889603@nixpkgs.nixlore.dev>
In-Reply-To: <258397@nixpkgs.nixlore.dev>
References: <258397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258397#issuecomment-1773889603
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @bjornfor yeah me too. See [Fred78290/nct6687d#52](https://github.com/Fred78290/nct6687d/issues/52)
> 
> Could you test whether it works on that machine? Just build the package for your kernelPackages and then `sudo insmod result/lib/modules/*/updates/nct6687.ko.xz`. It'll just magically show up in `sensors`.

```
$ sudo insmod /nix/store/hdx4vm6vm11p79ja8k54xvq4hd4yij8i-nct6687d-unstable-2023-09-22/lib/modules/6.1.57/extra/nct6687.ko.xz 
insmod: ERROR: could not insert module /nix/store/hdx4vm6vm11p79ja8k54xvq4hd4yij8i-nct6687d-unstable-2023-09-22/lib/modules/6.1.57/extra/nct6687.ko.xz: No such device
```

I apparently misremembered the chip: I have _another_ machine with a working nct6776 (close but not close enough), but the machine I was thinking of has a different chip. This is the issue I have: https://github.com/lm-sensors/lm-sensors/issues/154
