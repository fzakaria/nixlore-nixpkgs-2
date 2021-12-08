From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update public-inbox to 1.8.0 and add systemd services
Date: Wed, 08 Dec 2021 19:01:57 +0000
Message-ID: <104457.c989106739@nixpkgs.nixlore.dev>
In-Reply-To: <104457@nixpkgs.nixlore.dev>
References: <104457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104457#issuecomment-989106739
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using ZFS as my filesystem, and I suspect @GrahamcOfBorg to also use ZFS. The build notably works if I use a tmpfs for the build directory!
```
$ sudo mkdir /tmpfs
$ sudo mount -t tmpfs -o size=4G,mode=1777 tmpfs /tmpfs
$ sudo TMPDIR=/tmpfs nix-build -A public-inbox
[...]
/nix/store/amxqkdv3ysg87j06anx3sly7ipyfsz6y-perl5.34.0-public-inbox-1.7.0
```
