From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xinit: fix cross-compiling
Date: Wed, 20 Oct 2021 03:14:04 +0000
Message-ID: <141903.c947284442@nixpkgs.nixlore.dev>
In-Reply-To: <141903@nixpkgs.nixlore.dev>
References: <141903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141903#issuecomment-947284442
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there's some problems in `bin/startx`

```
sysclientrc=/nix/store/rj8xsd1zj996j4f8bh8x1ng19d15y6w2-xinit-aarch64-unknown-1 -gnu-1.4.1/etc/X11/xinit/xinitrc

userserverrc=$HOME/.xserverrc
sysserverrc=/nix/store/rj8xsd1zj996j4f8bh8x1ng19d15y6w2-xinit-aarch64-unknown-1 -gnu-1.4.1/etc/X11/xinit/xserverrc
defaultclient=xterm
defaultserver=/nix/store/nzh454s6ziry7n0yj9y6vnbsv8xg69s0-xorg-server-aarch64-unknown-1 -gnu-1.20.13/bin/X
```

when it should be 
```
sysclientrc=/nix/store/mxd6541naki8673njjkq0d153vlwsskv-xinit-1.4.1/etc/X11/xinit/xinitrc

userserverrc=$HOME/.xserverrc
sysserverrc=/etc/X11/xinit/xserverrc
defaultclient=xterm
defaultserver=/nix/store/w57pb93k61c1rv5g4gqljp2zm42zxkhq-xorg-server-1.20.13/bin/X
```
