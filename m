From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/user-groups: Add to $NIX_PROFILES paths
Date: Wed, 19 Jul 2023 09:53:30 +0000
Message-ID: <241518.c1641782032@nixpkgs.nixlore.dev>
In-Reply-To: <241518@nixpkgs.nixlore.dev>
References: <241518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241518#issuecomment-1641782032
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't want to add any invalid path. If we set `config.nix.settings.use-xdg-base-directories`, `~/.nix-profile` shouldn't be used.

Great idea! 
Unfortunately
nix's expected nix_path can change at any time
```console
$ ls ~/.nix-profile
"/home/gerg/.nix-profile": No such file or directory (os error 2)
$ cat /etc/nix/nix.conf | grep use-xdg-base-directories
use-xdg-base-directories = true
$ echo "use-xdg-base-directories = false" > ~/.config/nix/nix.conf
$ nix profile install nixpkgs#hello
$ ls ~/.nix-profile
bin  manifest.json  share
$
```
