From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell runs old version
Date: Thu, 01 Sep 2022 10:22:44 +0000
Message-ID: <189221.c1234073658@nixpkgs.nixlore.dev>
In-Reply-To: <189221@nixpkgs.nixlore.dev>
References: <189221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189221#issuecomment-1234073658
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> or you can click this link on https://search.nixos.org

thanks. didn't knew that
```
[davidak@gaming:~]$ nix run github:nixos/nixpkgs/nixos-unstable#scorecard version
         __  ____     ____    ___    ____    _____    ____      _      ____    ____
        / / / ___|   / ___|  / _ \  |  _ \  | ____|  / ___|    / \    |  _ \  |  _ \
       / /  \___ \  | |     | | | | | |_) | |  _|   | |       / _ \   | |_) | | | | |
  _   / /    ___) | | |___  | |_| | |  _ <  | |___  | |___   / ___ \  |  _ <  | |_| |
 (_) /_/    |____/   \____|  \___/  |_| \_\ |_____|  \____| /_/   \_\ |_| \_\ |____/
./scorecard: Security Scorecards

GitVersion:    v4.6.0
GitCommit:     2cbf5afd5460b51fd40939f8c44b32543b1a0bcb
GitTreeState:  clean
BuildDate:     2022-08-18T21:58:35Z
GoVersion:     go1.18.5
Compiler:      gc
Platform:      linux/amd64
```
that does work. so there has to be an issue with the channel

> run `nix-channel --list` and `nix-instantiate --eval -E '(import <nixos-unstable> {}).lib.version'` on your normal user and we should have found the issue

the first has empty output, so i think it has no channels. the second puts out the same version as root
```
[root@gaming:~]# nix-channel --list
home-manager https://github.com/nix-community/home-manager/archive/release-22.05.tar.gz
nixos https://nixos.org/channels/nixos-22.05
nixos-hardware https://github.com/NixOS/nixos-hardware/archive/master.tar.gz
nixos-unstable https://nixos.org/channels/nixos-unstable
```
that does look correct and i think `nix-channel --update` should update all channels, but i also run the update for the specific channel, so it should be up to date
```
[root@gaming:~]# nix-instantiate --eval -E '(import <nixos-unstable> {}).lib.version'
"22.11pre405311.97747d3209e"
```
is that the latest version or maybe an old one?
```
[davidak@gaming:~/code/pyzufall]$ nix-shell '<nixos-unstable>' -p scorecard --run 'readlink -f $(which scorecard)'
/nix/store/nydkvcw9nqwhnlr665w9kaink3wk987k-scorecard-4.2.0/bin/scorecard
```
