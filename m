From: "badmutex" <badmutex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tuxtype segfaults
Date: Sat, 22 Aug 2020 16:09:28 +0000
Message-ID: <89374.c678659145@nixpkgs.nixlore.dev>
In-Reply-To: <89374@nixpkgs.nixlore.dev>
References: <89374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89374#issuecomment-678659145
X-GitHub-Login: badmutex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

heya! been debugging this, and it seems that the segfault is caused by missing svg files.
i've hacked loader.c to hardcode a custom data directory where the svg images are manually generated (needs `imagemagick` and `potrace`)

in case anyone else wants to poke at this (and for my future self):
```
$ # clone tuxtype
$ nix-shell <nixpkgs> -A tuxtype 
$ patchPhase && ./configure --prefix=/tmp/tuxtype.install --without-sdlpango CFLAGS='-g3 -O0'
$ make install
$ /tmp/tuxtype.install/bin/tuxtype -w -d
$ coredumptctl list
$ coredumptctl gdb <pid>
gdb> bt
```
