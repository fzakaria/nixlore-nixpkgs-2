From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pystemd: 0.6.0 -> 0.8.0
Date: Sun, 11 Oct 2020 17:48:42 +0000
Message-ID: <100263.c706741166@nixpkgs.nixlore.dev>
In-Reply-To: <100263@nixpkgs.nixlore.dev>
References: <100263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100263#issuecomment-706741166
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also verified things work with Python 3.8:
```
❯ nix-shell -I nixpkgs=$PWD -p python38 python38.pkgs.pystemd

[nix-shell:~/dev/nixos/nixpkgs-20.09]$ python
Python 3.8.5 (default, Jul 20 2020, 13:26:22) 
[GCC 9.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> from pystemd.systemd1 import Unit
>>> unit = Unit(b'display-manager.service')
>>> unit.load()
>>> unit.Unit.ActiveState
b'active'
```

Thanks!
