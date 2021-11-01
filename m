From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bash: upgrade default version to 5
Date: Mon, 01 Nov 2021 21:55:20 +0000
Message-ID: <133495.c956691071@nixpkgs.nixlore.dev>
In-Reply-To: <133495@nixpkgs.nixlore.dev>
References: <133495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133495#issuecomment-956691071
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following command changed behaviour under `sh` (but not bash):
```
a=~/foo:~/bar:~/baz; echo $a
```
```
$ nix build -f '<nixpkgs>' bash bash_4
$ ls -l
lrwxrwxrwx 1 slyfox users 55 Nov  1 21:52 result -> /nix/store/wadmyilr414n7bimxysbny876i2vlm5r-bash-5.1-p8
lrwxrwxrwx 1 slyfox users 56 Nov  1 21:52 result-1 -> /nix/store/4y0aacvxrkj3v7wayxpfxjda3km7c72a-bash-4.4-p23

$ /nix/store/wadmyilr414n7bimxysbny876i2vlm5r-bash-5.1-p8/bin/sh -c 'a=~/foo:~/bar:~/baz; echo $a'
/home/slyfox/foo:~/bar:~/baz
$ /nix/store/wadmyilr414n7bimxysbny876i2vlm5r-bash-5.1-p8/bin/bash -c 'a=~/foo:~/bar:~/baz; echo $a'
/home/slyfox/foo:/home/slyfox/bar:/home/slyfox/baz
$ /nix/store/4y0aacvxrkj3v7wayxpfxjda3km7c72a-bash-4.4-p23/bin/bash -c 'a=~/foo:~/bar:~/baz; echo $a'
/home/slyfox/foo:/home/slyfox/bar:/home/slyfox/baz
$ /nix/store/4y0aacvxrkj3v7wayxpfxjda3km7c72a-bash-4.4-p23/bin/sh -c 'a=~/foo:~/bar:~/baz; echo $a'
/home/slyfox/foo:/home/slyfox/bar:/home/slyfox/baz
```
`sh` under `bash-5` stopped expanding `~` in the middle of a string before `:`. Not sure if it's intended or not.
