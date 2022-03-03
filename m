From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sile: 0.12.4
Date: Thu, 03 Mar 2022 21:15:27 +0000
Message-ID: <162514.c1058502021@nixpkgs.nixlore.dev>
In-Reply-To: <162514@nixpkgs.nixlore.dev>
References: <162514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162514#issuecomment-1058502021
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar Something has gone sideways with this package, perhaps you have an idea why. Up until just a few days ago I was using some older nix tooling (2.4?) locally. I was able to do things like run `nix-shell` with a sile package and get v0.12.2 working great. I now have `nix` v2.6.1 and am unable to get the same things to work. For example:

```console
$ nix run nixpkgs#sile -- --version
error: builder for '/nix/store/w4myzq4vb7a4piyhr6k4v5pxxjah7cpb-sile-0.12.2.drv' failed with exit code 1;
       last 10 log lines:
       > checking luaconf.h presence... yes
       > checking for luaconf.h... yes
       > checking for Lua header version... 5.2
       > checking if Lua header version matches 5.2... yes
       > checking if LUA_VERSION is defined... yes
       > checking for library containing exp... -lm
       > checking for library containing dlopen... -ldl
       > checking for library containing lua_load... -llua
       > checking for required Lua library cassowary... not found
       > configure: error: cannot find Lua library cassowary - install from luarocks package cassowary
       For full logs, run 'nix log /nix/store/w4myzq4vb7a4piyhr6k4v5pxxjah7cpb-sile-0.12.2.drv'.
```

(truncated because this isn't the first run attempt that shows the initial part of the build).

The same thing has started showing up in CI jobs and elsewhere. This is not directly related to this bump, but something seems to have gone wrong with the Lua dependencies and perhaps this bump will just propagate the problem.

Incidentally the Flake you setup for this project still works:

```console
$ nix run github:sile-typesetter/sile -- --version
SILE v0.12.4-f35e505-flake (Lua 5.2)
```
