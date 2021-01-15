From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam-run: can't use MIT shared memory
Date: Fri, 15 Jan 2021 20:15:29 +0000
Message-ID: <104412.c761175146@nixpkgs.nixlore.dev>
In-Reply-To: <104412@nixpkgs.nixlore.dev>
References: <104412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104412#issuecomment-761175146
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tried to do it manually (I directly checkout to the branch created by nixpkgs review) , and it does not work:
```
$ nix-build -A steam-run
[...]
$ result/bin/steam-run /path/to/Natron
[...]
X Error of failed request:  BadAccess (attempt to access private resource denied)
[...]
$ git log
commit f1b3f7ab1a7f6372192bf4730fb315f81e9407e8 (HEAD, refs/nixpkgs-review/1)
Author: Jonathan Ringer <jonringer117@gmail.com>
Date:   Fri Jan 15 10:22:13 2021 -0800

    steam-fhsenv: don't unshare pid
    
    Some applications such as Natron need access to MIT-SHM or other
    shared memory mechanisms. Unsharing the pid namespace
    breaks the ability for application to reference shared memory.
```
