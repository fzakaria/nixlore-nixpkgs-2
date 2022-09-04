From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk/meta.nix: add powerpc64le-linux to platforms
Date: Sun, 04 Sep 2022 21:57:17 +0000
Message-ID: <180032.c1236422196@nixpkgs.nixlore.dev>
In-Reply-To: <180032@nixpkgs.nixlore.dev>
References: <180032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180032#issuecomment-1236422196
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should be able to produce the exact same `drv` even without powerpc64le-linux hardware.  I ran the following commands on both my Talos2 and an x86_64 machine and the drv-hash came out the same (note you must override the `system` attrtibute!):

```
$ git rev-parse HEAD
f24148ab1fabeb1a12e2c28d995fac16ba321bef

$ nix-instantiate . -A jdk11_headless --option system powerpc64le-linux
/nix/store/47fyvb1yx2pf19c9b9s8q91fzy6r8i99-openjdk-headless-11.0.15+10.drv
```
