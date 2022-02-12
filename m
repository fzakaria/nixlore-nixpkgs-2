From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: Don't glob in prefix/suffix
Date: Sat, 12 Feb 2022 01:30:00 +0000
Message-ID: <159394.c1036916670@nixpkgs.nixlore.dev>
In-Reply-To: <159394@nixpkgs.nixlore.dev>
References: <159394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159394#issuecomment-1036916670
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reverting 16d0b4a69f94adb523da8732b231b0d1738bd713 and pulling in `makeWrapper` from this PR does seem to produce a wrapper with variables now!

before:
```
#! /nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash -e
exec -a "$0" "/nix/store/y67nv8hj7ff5z51h6hj39ryy6jphh4x4-prosody-0.11.12/bin/.prosody-wrapped"  "$@"
```

after:
```
#! /nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash -e
LUA_PATH=${LUA_PATH:+';'$LUA_PATH';'}
LUA_PATH=${LUA_PATH/';''/nix/store/45i96rpdl9j9xvgg4csqfm126wmrknaz-lua-5.2.4-env/share/lua/5.2/?/init.lua'';'/';'}
LUA_PATH='/nix/store/45i96rpdl9j9xvgg4csqfm126wmrknaz-lua-5.2.4-env/share/lua/5.2/?/init.lua'$LUA_PATH
LUA_PATH=${LUA_PATH#';'}
LUA_PATH=${LUA_PATH%';'}
export LUA_PATH
LUA_PATH=${LUA_PATH:+';'$LUA_PATH';'}
LUA_PATH=${LUA_PATH/';''/nix/store/45i96rpdl9j9xvgg4csqfm126wmrknaz-lua-5.2.4-env/share/lua/5.2/?.lua'';'/';'}
LUA_PATH='/nix/store/45i96rpdl9j9xvgg4csqfm126wmrknaz-lua-5.2.4-env/share/lua/5.2/?.lua'$LUA_PATH
LUA_PATH=${LUA_PATH#';'}
LUA_PATH=${LUA_PATH%';'}
export LUA_PATH
LUA_CPATH=${LUA_CPATH:+';'$LUA_CPATH';'}
LUA_CPATH=${LUA_CPATH/';''/nix/store/45i96rpdl9j9xvgg4csqfm126wmrknaz-lua-5.2.4-env/lib/lua/5.2/?.so'';'/';'}
LUA_CPATH='/nix/store/45i96rpdl9j9xvgg4csqfm126wmrknaz-lua-5.2.4-env/lib/lua/5.2/?.so'$LUA_CPATH
LUA_CPATH=${LUA_CPATH#';'}
LUA_CPATH=${LUA_CPATH%';'}
export LUA_CPATH
exec -a "$0" "/nix/store/wcsvky0cf9k56n2ax6m0sppm095fs724-prosody-0.11.12/bin/.prosody-wrapped"  "$@"
```
