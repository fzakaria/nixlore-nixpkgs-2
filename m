From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] pkgs/uwsgi: fix compiling and linking the php plugin in uwsgi
Date: Tue, 22 Dec 2020 13:45:13 +0000
Message-ID: <107403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107403
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

fixes #97352 - it enables the use of the php plugin of uwsgi.

###### Things done

I tested in a nixos docker container, on ArchLinux host:
```sh
$ docker run -ti --rm -v ~/src/nixpkgs:/nixpkgs nixos/nix:latest
# nix-build -E 'with import <nixpkgs> {}; uwsgi.override { plugins=[ "php" ]; }' # fails as specified in the bug 97352

# NIX_PATH=nixpkgs=/nixpkgs nix-build -E 'with import <nixpkgs> {}; uwsgi.override { plugins=[ "php" ]; }' # works
```
###### Explanation of the changes

The root of the problem is that uwsgi has a bit of a different build system, and it would expect to find the `php-config` binary in order to set it's compiler and linker flags. There was an additional problem that the uwsgi-php plugin needs to also link with the `session.so` php extension - which on NixOS is a separate package¹.

The first problem was solved by adding all the required `buildInputs` to the uwsgi package so that it can find all the needed header files, libraries and to have php-config in its PATH.

I also had to patch uwsgi to **not** look for `php_session.h` with a path like this `#include "ext/session/php_session.h"`, since on NixOS it's just in `…php-session-7.4.8-dev/include`.

Third, I had to patch the uwsgi build system for the php plugin to explicitly add the `session.so` library and its rpath to `LDFLAGS`. In the nix expression that's exported as the UWSGICONFIG_PHP_LDFLAGS environment variable. It's important that these flags are not used for the main uwsgi binary, but just for the php-plugin shared object.

¹ not sure why the session extension is separated on NixOS, it's builtin in libphp.so on both Debian/Ubuntu and ArchLinux - something to be discussed by the PHP team i guess.

ps.
this is my first involvement with the NixOS project, so I'm open to any criticism and suggestions.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107403
base-commit: 86ff1e45cece6f001cf0971559cdec6d25bb9db7
