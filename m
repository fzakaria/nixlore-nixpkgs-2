From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mongodb: fixes build and sanitize package
Date: Fri, 13 May 2022 19:40:40 +0000
Message-ID: <172009.rc872730675@nixpkgs.nixlore.dev>
In-Reply-To: <172009.rc872653919@nixpkgs.nixlore.dev>
References: <172009@nixpkgs.nixlore.dev> <172009.rc872653919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172009#discussion_r872730675
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/v4_0.nix b/pkgs/servers/nosql/mongodb/v4_0.nix
> @@ -11,7 +11,15 @@ let
> [...]
> -  patches =
> -    [ ./forget-build-dependencies.patch ./mozjs-45_fix-3-byte-opcode.patch ]
> +  patches = [
> +    ./forget-build-dependencies.patch
> +    ./mozjs-45_fix-3-byte-opcode.patch
> +    ./mongodb-4.0-glibc-2.34.patch # https://github.com/NixOS/nixpkgs/issues/171928
> +   (fetchpatch {
> +      name = "mongodb-4.4.1-gcc11.patch";

@andersk https://github.com/NixOS/nixpkgs/issues/155121#issuecomment-1120304376 is a good reason to keep it around.

@bryanasdev000 Sorry my mistake I missread the error.  It only fails on darwin and it is the `asio-no-experimental-string-view.patch` patch (darwin only) that fails to apply.
```
       last 10 log lines:
       > applying patch /nix/store/k0xlii3xyxlfparmx0w9ylmc75swgfbc-mongodb-4.0-glibc-2.34.patch
       > patching file src/mongo/stdx/thread.h
       > applying patch /nix/store/pmzplzw7nd78jrc3wf9y2jdarww58q6y-mongodb-4.4.1-gcc11.patch
       > patching file src/mongo/db/exec/plan_stats.h
       > Hunk #1 succeeded at 34 with fuzz 2 (offset 1 line).
       > applying patch /nix/store/f57czlnkrc71v6dh5k76msr3nc6jw12s-asio-no-experimental-string-view.patch
       > patching file src/third_party/asio-master/asio/include/asio/detail/config.hpp
       > Hunk #1 FAILED at 786.
       > Hunk #2 FAILED at 794.
       > 2 out of 2 hunks FAILED -- saving rejects to file src/third_party/asio-master/asio/include/asio/detail/config.hpp.rej

```
