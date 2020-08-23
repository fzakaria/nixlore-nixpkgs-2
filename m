From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sponsorblock.nix in mpvScripts has a typo
Date: Sun, 23 Aug 2020 13:53:51 +0000
Message-ID: <96041.c678777315@nixpkgs.nixlore.dev>
In-Reply-To: <96041@nixpkgs.nixlore.dev>
References: <96041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96041#issuecomment-678777315
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that `mpvScripts.sponsorblock` is not yet present on the `nixos-20.03` nor the `nixos-unstable` channels at the time of writing.

Checking out the introducing commit in nixpkgs evaluates just fine and works as expected, ruling out a naming issue:

```
cd ~/src/nixpkgs
git checkout 1d18e350236130f7570d6a8fc67ad0234e82247e
nix-build -E 'with import ./. {}; pkgs.mpv.override { scripts = [ pkgs.mpvScripts.mpris pkgs.mpvScripts.sponsorblock ]; }'
./result/bin/mpv 'https://www.youtube.com/watch?v=jn5M48MVWyg'
```
