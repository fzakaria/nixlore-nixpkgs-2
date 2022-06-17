From: "yipengsun" <yipengsun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/preloadLibraries: init
Date: Fri, 17 Jun 2022 19:20:02 +0000
Message-ID: <177788.c1159165346@nixpkgs.nixlore.dev>
In-Reply-To: <177788@nixpkgs.nixlore.dev>
References: <177788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177788#issuecomment-1159165346
X-GitHub-Login: yipengsun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> libc.so.6 can't generally be used with an ld.so from different version as they share details of internal structure of glibc. I think this change will break all the glibc-using binaries that are not linked against currently active glibc (while previously they worked and loaded their version of `libc.so.6` that matches their `ld.so`).

Suppose I have some long-running process in a `nix develop` environment (say, doing some numerical computation) while I update the system-wide `glibc`. If I enable the `system.preloadLibraries` option, would that break my long-running process in the `nix develop` environment?
