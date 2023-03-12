From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xivlauncher: closure does not include aria2
Date: Sun, 12 Mar 2023 16:00:57 +0000
Message-ID: <220065.c1465235697@nixpkgs.nixlore.dev>
In-Reply-To: <220065@nixpkgs.nixlore.dev>
References: <220065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220065#issuecomment-1465235697
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

argh, that's annoying.

```console
$ strings /nix/store/is5fyz8wq5g78hvibx9xi9f1ksgyglx3-XIVLauncher-1.0.3/lib/XIVLauncher/XIVLauncher.Core | rg aria2c
Aria2c
Aria2c downloads (recommended)
$ # `-e l`: search for 16-bit little-endian strings
$ strings -e l /nix/store/is5fyz8wq5g78hvibx9xi9f1ksgyglx3-XIVLauncher-1.0.3/lib/XIVLauncher/XIVLauncher.Core | rg aria2c
aria2c-xl
aria2c-xl.exe
/nix/store/4cznv3y10malvb54vrggnm4y3d94gc6l-aria2-1.36.0-bin/bin/aria2c
```

fixing the missing dependency should be fairly easy – you need to make a file as part of the xivlauncher build that contains the path to aria2c as ASCII/UTF-8 so that nix will see it. there's an idiomatic way to do this (ending up with a file under `nix-support`), but I can't remember the details; if you feel like looking into it, feel free to open a PR, else I'll try to get around to it at some point.
