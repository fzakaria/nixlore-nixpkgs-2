From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Fri, 19 Feb 2021 01:54:33 +0000
Message-ID: <105026.c781759243@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-781759243
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like `openbsm` (which is an input for `darwin.system_cmds`) doesn't build with the latest changes:
> 
> ```
> Undefined symbols for architecture arm64:
> ```

This is something I've been seeing a lot since setting `MACOSX_DEPLOYMENT_TARGET` to `11.0`. `configure` scripts using libtool will not correctly pass `-Wl,undefined -Wl,-dynamic-lookup` since they are checking for versions starting with `10`. There's a [change to libtool2](https://lists.gnu.org/archive/html/libtool-patches/2020-06/msg00001.html) that seems to have been mostly ignored by upstream. I've applied this as a patch to libtool2 in nixpkgs, but since it's part of `configure` scripts it won't have any effect unless the configure script is regenerated (for example, by including `autoreconfHook` in `nativeBuildInputs`).
