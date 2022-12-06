From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: btrfsutil Python module can't be imported
Date: Tue, 06 Dec 2022 14:33:40 +0000
Message-ID: <204672.c1339478202@nixpkgs.nixlore.dev>
In-Reply-To: <204672@nixpkgs.nixlore.dev>
References: <204672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204672#issuecomment-1339478202
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: it seems like the `btrfsutil` module doesn't work even on commits that introduced it properly...

To verify, run in a Nixpkgs checkout:
```console
$ git checkout 3f13f714066d2593d59d0eab894bbc5fb956950c
<...>
HEAD is now at 3f13f714066 Merge pull request #173436 from lopsided98/btrfs-progs-python

$ NIX_PATH=nixpkgs=$PWD nix-shell --option substituters https://cache.nixos.org/ -p 'python3.withPackages (p: [ p.btrfsutil ])' --command 'python3 -c "import btrfsutil; exit(0)"'
these 2 derivations will be built:

<...output elided for brevity...>

building '/nix/store/s4chdlv6sm1k2ny6kgbpm8phdjckf2c4-python3-3.9.12-env.drv'...
created 260 symlinks in user environment
Traceback (most recent call last):
  File "<string>", line 1, in <module>
ModuleNotFoundError: No module named 'btrfsutil'
```
