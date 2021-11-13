From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsbsms: init at 2.0.2 and 2.3.0
Date: Sat, 13 Nov 2021 21:57:20 +0000
Message-ID: <145154.c968153953@nixpkgs.nixlore.dev>
In-Reply-To: <145154@nixpkgs.nixlore.dev>
References: <145154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145154#issuecomment-968153953
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it is failing on aarch because flags `-msse` is for x86 only. i tried adding
> 
> ```nix
>   # Fix buidling in platforms other than x86
>   SBSMS_CFLAGS = (
>     if stdenv.isx86_64 then "$SBSMS_CFLAGS -msse"
>     else "$SBSMS_CFLAGS"
>   );
>   CXXFLAGS = lib.optionalString stdenv.isx86_64 "-msse";
> ```
> 
> but seems like it's not accomplishing what i want

Do you want to try to fix `aarch64-linux` first, or can you go ahead and merge this PR. Otherwise LGTM.

You (or someone else) can always fix `aarch64-linux` later.

BTW, you can also mark `aarch64` as broken.

Edit: forget it, it seems you fixed it already.
