From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python environments miss packages on WSL
Date: Mon, 21 Jun 2021 15:27:39 +0000
Message-ID: <127644.c865126020@nixpkgs.nixlore.dev>
In-Reply-To: <127644@nixpkgs.nixlore.dev>
References: <127644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127644#issuecomment-865126020
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edibopp, I can't replicate. I've been successfully running Nix/Python on WSL2 for the last year, and it generally works well for me.

Here's my terminal with those commands:
```bash
drewrisinger@LAPTOP:~$ uname -a
Linux LAPTOP-... 5.4.72-microsoft-standard-WSL2 #1 SMP Wed Oct 28 23:40:43 UTC 2020 x86_64 GNU/Linux
drewrisinger@LAPTOP:~$ nix-shell --run 'python -c "import numpy"' -p "python3.withPackages (p: with p; [numpy])"
drewrisinger@LAPTOP:~$ nix-channel --list
home-manager https://github.com/nix-community/home-manager/archive/master.tar.gz
nixpkgs https://nixos.org/channels/nixpkgs-unstable
```

Not sure if this is your problem, but maybe make sure that your (bash/fish/zsh) profile is sourcing the Nix environment scripts? That was one of the problems I had getting it setup.
