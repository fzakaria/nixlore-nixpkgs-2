From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Teamviewer never connects to its servers
Date: Thu, 25 Mar 2021 22:05:01 +0000
Message-ID: <96633.c807584473@nixpkgs.nixlore.dev>
In-Reply-To: <96633@nixpkgs.nixlore.dev>
References: <96633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96633#issuecomment-807584473
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem here seems to be that `teamviewerd` immediately terminates.

In NixOS, `services.teamviewer.enable` is suboptimal because it runs proprietary code as root, which many people want to avoid. It is also more cumbersome.

On Ubuntu, this works better: If you download the standalone binary (from https://www.teamviewer.com/en/download/linux/, `Other systems (not officially supported)`, `*.tar package`, `15.16.8`) and start `teamviewer`, the GUI starts `teamviewerd -n -f` automatically, running as your user, not root.

There:
```
teamviewer --version

 TeamViewer                           15.15.8  (TAR_NI) 
```
However, for some reason that doesn't work on NixOS. There I can see:
```
% nix-shell -p '(import <unstable> {}).teamviewer'
$ teamviewer --version

 TeamViewer                           15.15.5  (DEB) 
$ strace -fye execve teamviewer
[pid 12863] execve("/nix/store/9jni5yqx6z9ai62m6qxryi6zkw2j5fb0-teamviewer-15.15.5/share/teamviewer/tv_bin/teamviewerd", ["/nix/store/9jni5yqx6z9ai62m6qxry"..., "-n", "-f"], 0xdaa008 /* 134 vars */) = 0
[pid 12863] execve("/nix/store/9jni5yqx6z9ai62m6qxryi6zkw2j5fb0-teamviewer-15.15.5/share/teamviewer/tv_bin/.teamviewerd-wrapped", ["/nix/store/9jni5yqx6z9ai62m6qxry"..., "-n", "-f"], 0x1964008 /* 133 vars */) = 0
[pid 12873] +++ exited with 0 +++
```
On Ubuntu, if I start

* `teamviewerd -n -f` manually, the terminal closes by itself, and no process is running
* `strace -fy teamviewerd -n -f`, strace finishes running, but apparently `teamviewerd` backgrounds itself (afterwards visible in `ps aux | grep teamviewerd`).

It's weird that it backgrounds itself, given that `-f` is for `foreground` (and `-n` is for `no-installation`); I got this from `strings /nix/store/g88v72s132jnkcnfgv8dnavawcvmgsq2-teamviewer-15.8.3/share/teamviewer/tv_bin/.teamviewerd-wrapped | less`.

I think what we should try:

* Use the *Other systems* tar package instead of the deb, check if that makes `teamviewerd` run
* If not, debug further why it doesn't run
