From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foot: fix cross compilation
Date: Thu, 08 Jul 2021 20:39:08 +0000
Message-ID: <129642.c876730908@nixpkgs.nixlore.dev>
In-Reply-To: <129642@nixpkgs.nixlore.dev>
References: <129642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129642#issuecomment-876730908
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. Builds for me, and executes the same for both aarch64 (with qemu) and native. It stops execution though, because I'm not running wayland. Haven't tested with a wayland compositor.

aarch64 output:

```
qemu-aarch64 ./result/bin/foot
info: main.c:398: version: 1.8.1 -pgo +ime +graphemes
info: main.c:405: arch: Linux aarch64/64-bit
info: main.c:412: locale: en_US.UTF-8
warn: config.c:2924: no configuration found, using defaults
 err: wayland.c:1153: failed to connect to wayland; no compositor running?
info: main.c:579: goodbye
```

native output:

```
./result/bin/foot
info: main.c:398: version: 1.8.1 +pgo +ime +graphemes
info: main.c:405: arch: Linux x86_64/64-bit
info: main.c:412: locale: en_US.UTF-8
warn: config.c:2924: no configuration found, using defaults
 err: wayland.c:1153: failed to connect to wayland; no compositor running?
info: main.c:579: goodbye
```
