From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deploying nixos-unstable from 9a6aabc4 -> 937a9d1e breaks GLIBC on activation, requiring reboot
Date: Sun, 30 Apr 2023 13:53:54 +0000
Message-ID: <228899.c1529031100@nixpkgs.nixlore.dev>
In-Reply-To: <228899@nixpkgs.nixlore.dev>
References: <228899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228899#issuecomment-1529031100
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happened to me because I was using the hardened profile which introduces a scudo memory allocator to the system configuration. For some reason this was causing parts of the system to utilise the wrong glibc via LD_PRELOAD https://github.com/NixOS/nixpkgs/blob/4a9d9928dc01421b878cfe4a16961c1e4862d846/nixos/modules/profiles/hardened.nix#L22

@symphorien has added context from Matrix:

> alternatively you can contribute a solution, since you seem interested: `/etc/ld-nix.so.preload`  is introduced by a nix patch, you could replace it by/add `/etc/ld-nix-glibc-version.so.preload` and have the allocators modules only set themselves for the glibc version they are built with. This leaves stuff build for other glibcs unprotected but seems like an ok tradeoff
