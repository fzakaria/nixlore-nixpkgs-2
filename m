From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyyaml: 5.4.1.1 -> 6.0
Date: Mon, 13 Dec 2021 21:49:03 +0000
Message-ID: <145807.c992940875@nixpkgs.nixlore.dev>
In-Reply-To: <145807@nixpkgs.nixlore.dev>
References: <145807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145807#issuecomment-992940875
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected another failure down to this bump on `staging`: `lirc`:
```
$ nix build -f. -L lirc
...
lirc> PYTHONPATH=../python-pkg/lirc \
lirc> /nix/store/gn4gyzv93izh3lg5iqjb7l04k9r4hxv0-python3-3.9.9-env/bin/python ./data2hwdb ../configs ../configs \
lirc>     > lirc.hwdb
lirc> Traceback (most recent call last):
lirc>   File "/build/lirc-0.10.1/doc/./data2hwdb", line 112, in <module>
lirc>     main()
lirc>   File "/build/lirc-0.10.1/doc/./data2hwdb", line 100, in main
lirc>     db = database.Database(configdir, yamldir)
lirc>   File "/build/lirc-0.10.1/python-pkg/lirc/database.py", line 135, in __init__
lirc>     cf = yaml.load(f.read())
lirc> TypeError: load() missing 1 required positional argument: 'Loader'
lirc> make[2]: *** [Makefile:1263: lirc.hwdb] Error 1
```
