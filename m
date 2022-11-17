From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix-rebuild` doesn't work for targets with a different architecture
Date: Thu, 17 Nov 2022 15:59:42 +0000
Message-ID: <200398.c1318852022@nixpkgs.nixlore.dev>
In-Reply-To: <200398@nixpkgs.nixlore.dev>
References: <200398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200398#issuecomment-1318852022
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like I was missing `--max-jobs 0`:
> To build only on remote builders and disable building on the local machine, you can use the option --max-jobs 0 [0].

But this runs into the issue described in https://github.com/NixOS/nixpkgs/issues/166499:
```
$ sudo nixos-rebuild switch --flake /etc/nixos#rasp-pi --target-host rasp-pi.vpn.gibbr.org --max-jobs 0 --builders 'ssh://rasp-pi.vpn.gibbr.org aarch64-linux'
/nix/store/xcvbianp6ljciij03i7nhgiql0vz652a-nixos-rebuild/bin/nixos-rebuild: line 375: /nix/store/1gjq7k2a4ry774a8x9a8vgf9x3lflisk-coreutils-9.1/bin/mktemp: cannot execute binary file: Exec format error
```

[0] https://nixos.org/manual/nix/stable/advanced-topics/distributed-builds.html
