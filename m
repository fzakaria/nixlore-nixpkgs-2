From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bitscope tools don't seem to work
Date: Fri, 28 Jul 2023 07:42:51 +0000
Message-ID: <245730.c1655204804@nixpkgs.nixlore.dev>
In-Reply-To: <245730@nixpkgs.nixlore.dev>
References: <245730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245730#issuecomment-1655204804
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird. It works for me no matter how I run it:

```
$ cd $HOME
$ /nix/store/qznfhzfbdvw73wly3n4x0xxz1bhf64zv-bitscope-meter-2.0.FK22G/bin/bitscope-meter-2.0.FK22G

$ NIXPKGS_ALLOW_UNFREE=1 NIX_PATH=nixpkgs=$HOME/nixpkgs nix-shell -p bitscope.meter --run bitscope-meter-2.0.FK22G

$ cd nixpkgs
$ NIXPKGS_ALLOW_UNFREE=1 nix-build -A bitscope.meter && ./result/bin/bitscope-meter-2.0.FK22G 
```

I'm on NixOS 23.05 while running the app from nixpkgs-unstable / NixOS 23.11. EDIT: But it also works when nixpkgs is checked out at my current NixOS 23.05 verison.
