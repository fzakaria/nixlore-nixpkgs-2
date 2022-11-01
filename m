From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] foomatic-db ppd files
Date: Tue, 01 Nov 2022 18:12:53 +0000
Message-ID: <133537.rc1010752196@nixpkgs.nixlore.dev>
In-Reply-To: <133537.rc1010101275@nixpkgs.nixlore.dev>
References: <133537@nixpkgs.nixlore.dev> <133537.rc1010101275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133537#discussion_r1010752196
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/foomatic-db-engine/default.nix b/pkgs/misc/cups/drivers/foomatic-db-engine/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +  # they might add or enhance some funcionality:
> +  # cups cups-filters curl netcat-gnu samba wget
> +
> +  nativeBuildInputs = [ autoconf automake file makeWrapper ];
> +  # The following package would be "found"
> +  # by the configure script if available,
> +  # it might improve something in the final package:
> +  # a2ps ghostscript

Somehow yes.  If you put `a2ps` into `nativeBuildInputs`, the configure script will say something like

```
checking for a2ps... /nix/store/fhp0m7anlcx4zpzz7qy0kkyilpag5j5n-a2ps-4.14/bin/a2ps
```

For `a2ps` specifically, I couln't find any usage inside the `foomatic-db-engine` sources, so it *might* be some kind of leftover, but I can't really be sure.

This is similar to the list I put in another comment a few lines above: There are also packages that are referenced by the configure script if found, but they will also become a runtime dependency of the resulting `foomatic-db-engine` package in the end (in contrast to `a2ps` and `ghostscript` which will be "used" during the build process, but not be referenced by the result).

The result works fine without any of those packages as build inputs.  On the other hand, the configure script demands certain build inputs (like the `file` utility), so I came to the conclusion that these packages are deliberately treated as optional inputs and can be omitted to avoid bloating the build and the closure.

However, someday someone might be missing a feature that could be unlocked with one of those optional input packages and I hope these comments might point that someone into the right direction and save some debugging time.
