From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/preloadLibraries: init
Date: Fri, 17 Jun 2022 20:26:49 +0000
Message-ID: <177788.c1159205747@nixpkgs.nixlore.dev>
In-Reply-To: <177788@nixpkgs.nixlore.dev>
References: <177788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177788#issuecomment-1159205747
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > libc.so.6 can't generally be used with an ld.so from different version as they share details of internal structure of glibc. I think this change will break all the glibc-using binaries that are not linked against currently active glibc (while previously they worked and loaded their version of `libc.so.6` that matches their `ld.so`).
> 
> Suppose I have some long-running process in a `nix develop` environment (say, doing some numerical computation) while I update the system-wide `glibc`. If I enable the `system.preloadLibraries` option, would that break my long-running process in the `nix develop` environment?

If your `nix develop` environment happens to pull in different `glibc` version from what you are preloading I would expect it to break right at the application start.

If your `nix develop` application starts at the time when preloaded and linked glibc versions match, then it would start and run fine as preload is redundant and would act as a no-op. Later if system-wide `glibc` updates I would expect any `exec` call from you application to run executables linket against outdated `glibc` (pinned to the environment). They will get an inconsistent preload of old `ld.so` and fresh `libc.so.6`. I would expect crashes.
