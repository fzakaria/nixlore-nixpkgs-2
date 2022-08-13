From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.Libsystem: add missing modulemaps
Date: Sat, 13 Aug 2022 14:28:26 +0000
Message-ID: <186251.c1214168295@nixpkgs.nixlore.dev>
In-Reply-To: <186251@nixpkgs.nixlore.dev>
References: <186251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186251#issuecomment-1214168295
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's a couple of extra modulemaps here and there, for example `include/AppleArchive/module.modulemap`,
> `include/CommonCrypto/module.modulemap`,
> `include/EndpointSecurity/module.modulemap`, I see some are being copied, and some aren't. Since the logic is in sync with the headers, I assume those are already the correct set of `include/` subdirectories.

Those subdirectories are copied in full, so I assume they're already fine. (May also be stuff that is already used from ObjC.)

> Did you confirm all the symbols declared in the module maps are defined in the libraries we are copying? I assume since we're copying the modulemaps that correspond to the headers we've already been copying and using everything is ok.

The modulemaps don't declare symbols, they reference header files. If any of the header files reference symbols elsewhere, that'd already be a problem, I think?

But what I found is that not all header files referenced are present. I came up with this cludge:
```
$ awk '/header/ { for (i=1; i<=NF; ++i) { if ($i ~ "\"") { gsub(/"/, "", $(i)); print $(i) } } }' *.modulemap \
  | xargs ls 2>&1 | grep 'No such file'
ls: _structs.h: No such file or directory
ls: krb5/krb5.h: No such file or directory
ls: krb5/locate_plugin.h: No such file or directory
ls: krb5/preauth_plugin.h: No such file or directory
ls: stdarg.h: No such file or directory
ls: stdatomic.h: No such file or directory
ls: stdbool.h: No such file or directory
```
All of these issues come from `module.modulemap`:

- The `_structs.h` is an `exclude header` in module `Darwin`, so I'm not sure if that's an issue.

- The `krb5/*` headers are part of module `krb5`, so at least my testing with module `Darwin` wouldn't have picked up any issues with this.

- The missing `std*.h` headers are part of module `Darwin` and listed as "supplied by the compiler". Curiously, other headers that have that note _are_ present.

I think the krb5 one is interesting. There are several modules like this, like SQLite, zlib, etc, and headers are already present in our libsystem, but we package all of those separately. So we are already packaging headers here for which symbols are not present.
