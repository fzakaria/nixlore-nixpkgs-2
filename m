From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell runs old version
Date: Thu, 01 Sep 2022 13:48:16 +0000
Message-ID: <189221.c1234307559@nixpkgs.nixlore.dev>
In-Reply-To: <189221@nixpkgs.nixlore.dev>
References: <189221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189221#issuecomment-1234307559
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do you get a newer version on root or also the old 4.2.0 copy?
```
[root@gaming:~]# nix-shell '<nixos-unstable>' -p scorecard --run "scorecard version"
...
GitVersion:    v4.2.0
```
same version

> Only other thing I can think of is keep adding `-v` flags (e.g. `-vvvvvv`) until you notice something weird
```
[davidak@gaming:~/code/pyzufall]$ nix-shell '<nixos-unstable>' -p scorecard --run 'readlink -f $(which scorecard)' -v
evaluating file '/nix/store/nclw2kbg243fi1qn5yxl0mdnr6hk1jcr-nixos-22.05/nixos/default.nix'
...
/nix/store/nydkvcw9nqwhnlr665w9kaink3wk987k-scorecard-4.2.0/bin/scorecard
```
so i would say it's using the package from 22.05 channel. i might use the command wrong

man page has the example: `nix-shell '<nixpkgs>' -A pan` so i think i do it correctly

now i think it could be an issue with Nix or nix-shell
```
[davidak@gaming:~/code/pyzufall]$ nix-shell '<nixos>' -p hello --run "readlink -f $(which hello)"
/nix/store/hkgpl034l6c5zgzhks2dyp7p41z6qyc4-hello-2.12/bin/hello
```
```
[davidak@gaming:~/code/pyzufall]$ nix-shell '<nixos-unstable>' -p hello --run "readlink -f $(which hello)"
/nix/store/hkgpl034l6c5zgzhks2dyp7p41z6qyc4-hello-2.12/bin/hello
```
this shouldn't be the same version
