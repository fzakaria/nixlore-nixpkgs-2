From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: "error: opening directory '/nix/store/.../: Too many open files"
Date: Mon, 17 Jul 2023 10:08:47 +0000
Message-ID: <220990.c1637775966@nixpkgs.nixlore.dev>
In-Reply-To: <220990@nixpkgs.nixlore.dev>
References: <220990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220990#issuecomment-1637775966
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am hitting this when I do

```
$ sudo nixos-rebuild switch --flake '/home/ollie/dotcharles#'
```

If I do 

```
$ ulimit -n 65535
```

as suggested above, the `nixos-rebuild` call succeeds. This is from a machine running NixOS 22.11, trying to upgrade to NixOS 23.05.
