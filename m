From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iniparser: tweak include path for compatibility
Date: Sun, 04 Dec 2022 17:03:03 +0000
Message-ID: <203388.r1203681995@nixpkgs.nixlore.dev>
In-Reply-To: <203388@nixpkgs.nixlore.dev>
References: <203388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203388#pullrequestreview-1203681995
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Sorry for the delay, I've been too busy.

Could you describe this change a bit more in the commit message body?
E.g., that it is required for `apacheHttpdPackages.mod_tile` and do you have any references of upstream (or other Linux distributions) recommending/doing this?
Otherwise the Git history won't contain enough information to figure out why we made this change.

I've had a quick look and e.g. Arch Linux doesn't seem to do this:
https://archlinux.org/packages/extra/x86_64/iniparser/
```
usr/include/dictionary.h
usr/include/iniparser.h
```
Maybe we can/should fix the other packages instead?

Also: When trying to build `apacheHttpdPackages.mod_tile` I get a different error:
```
In file included from /nix/store/a4gmisgapdmickxv0ns6br4n42lcz4s1-mapnik-unstable-2022-10-18/include/mapnik/map.hpp:28,
                 from src/gen_tile.cpp:2:
/nix/store/a4gmisgapdmickxv0ns6br4n42lcz4s1-mapnik-unstable-2022-10-18/include/mapnik/color.hpp:33:10: fatal error: boost/operators.hpp: No such file or directory
   33 | #include <boost/operators.hpp>
      |          ^~~~~~~~~~~~~~~~~~~~~
compilation terminated.
make[1]: *** [Makefile:1183: src/renderd-gen_tile.o] Error 1
```
-> Not sure if we really want this change.
