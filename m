From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel modules vanished after updating to 21.05?
Date: Mon, 19 Jul 2021 11:01:35 +0000
Message-ID: <126967.c882453795@nixpkgs.nixlore.dev>
In-Reply-To: <126967@nixpkgs.nixlore.dev>
References: <126967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126967#issuecomment-882453795
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i have g_serial but not the others im running unstable
```
modinfo g_serial
filename:       /run/current-system/kernel-modules/lib/modules/5.12.9-zen1/kernel/drivers/usb/gadget/legacy/g_serial.ko.xz
```

could you give the store path to the kernel with pwm-lpss,pwm-lpss-platform
if you're currently running it you can get it by doing
`nix-shell -p chase --run "chase $(chase $(chase /run/current-system/kernel-modules)/bzImage)"`

i will then use `nix-store --realise` to download the path from hydra
