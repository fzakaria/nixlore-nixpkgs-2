From: "rrrnld" <rrrnld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lua modules are broken
Date: Sun, 26 Jun 2022 11:36:57 +0000
Message-ID: <179180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179180
X-GitHub-Login: rrrnld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
i have tried setting up a lua environment and realized that using the built-in luaModules are currently broken. This is a separate issue for tracking the progress of https://github.com/NixOS/nixpkgs/issues/169229#issuecomment-1159545834 .

### Steps To Reproduce

Create a `flake.nix` with the following contents:
```
{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = github:NixOS/nixpkgs;
    utils.url = github:numtide/flake-utils;
  };

  outputs = { self, nixpkgs, utils }: utils.lib.eachDefaultSystem(system:
  let
    pkgs = nixpkgs.legacyPackages.${system};
    lib = pkgs.lib;
    lua = pkgs.lua5_3.withPackages(ps: with ps; [
      cjson
      http
    ]);
  in {
    devShells.default = pkgs.mkShell rec {
      buildInputs = [
        lua
      ];
    };
  });
}
```
My `flake.lock` looks like this:
```
{
  "nodes": {
    "nixpkgs": {
      "locked": {
        "lastModified": 1654931879,
        "narHash": "sha256-OyKm0DPMaHdRcZ8c+jaXmecEeSe3Fd1K+yirg7zDsys=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "c0d782e7b7b81174e056f7dbc991e82314488239",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
    "root": {
      "inputs": {
        "nixpkgs": "nixpkgs",
        "utils": "utils"
      }
    },
    "utils": {
      "locked": {
        "lastModified": 1653893745,
        "narHash": "sha256-0jntwV3Z8//YwuOjzhV2sgJJPt+HY6KhU7VZUL0fKZQ=",
        "owner": "numtide",
        "repo": "flake-utils",
        "rev": "1ed9fb1935d260de5fe1c2f7ee0ebaae17ed2fa1",
        "type": "github"
      },
      "original": {
        "owner": "numtide",
        "repo": "flake-utils",
        "type": "github"
      }
    }
  },
  "root": "root",
  "version": 7
}
```
Try verifying whether the [lua-http](https://daurnimator.github.io/lua-http/0.3/) as well as the [cjson](https://kyne.com.au/~mark/software/lua-cjson-manual.html) would are available in a Lua REPL (example copied from the lua-http docs):
```
Lua 5.3.6  Copyright (C) 1994-2020 Lua.org, PUC-Rio
> local http_request = require "http.request"
> local headers, stream = assert(http_request.new_from_uri("http://example.com"):go())
stdin:1: attempt to index a nil value (global 'http_request')
stack traceback:
	stdin:1: in main chunk
	[C]: in ?
> local body = assert(stream:get_body_as_string())
stdin:1: attempt to index a nil value (global 'stream')
stack traceback:
	stdin:1: in main chunk
	[C]: in ?
> if headers:get ":status" ~= "200" then
>>     error(body)
>> end
stdin:1: attempt to index a nil value (global 'headers')
stack traceback:
	stdin:1: in main chunk
	[C]: in ?
> print(body)
nil
```
The error raised by cjson is different, and I don't know if it's directly related:
```
Lua 5.3.6  Copyright (C) 1994-2020 Lua.org, PUC-Rio
> local json = require "cjson"
error loading module 'cjson' from file '/nix/store/f392f68bh95j6mz8hz2lx91jd6sf6cfh-lua-5.3.6-env/lib/lua/5.3/cjson.so':
	/nix/store/f392f68bh95j6mz8hz2lx91jd6sf6cfh-lua-5.3.6-env/lib/lua/5.3/cjson.so: undefined symbol: lua_objlen
stack traceback:
	[C]: in ?
	[C]: in function 'require'
	stdin:1: in main chunk
	[C]: in ?
```
This behavior is consistent across different versions of the lua as well as the luajit packages. The modules seem to be installed fine:
``` bash
which lua 
# /nix/store/f392f68bh95j6mz8hz2lx91jd6sf6cfh-lua-5.3.6-env/bin/lua
fd http /nix/store/f392f68bh95j6mz8hz2lx91jd6sf6cfh-lua-5.3.6-env/
# /nix/store/f392f68bh95j6mz8hz2lx91jd6sf6cfh-lua-5.3.6-env/http-0.3-0-rocks
# /nix/store/f392f68bh95j6mz8hz2lx91jd6sf6cfh-lua-5.3.6-env/share/lua/5.3/http
fd cjson /nix/store/f392f68bh95j6mz8hz2lx91jd6sf6cfh-lua-5.3.6-env/
# /nix/store/f392f68bh95j6mz8hz2lx91jd6sf6cfh-lua-5.3.6-env/lib/lua/5.3/cjson.so
# /nix/store/f392f68bh95j6mz8hz2lx91jd6sf6cfh-lua-5.3.6-env/lua-cjson-2.1.0.6-1-rocks
# /nix/store/f392f68bh95j6mz8hz2lx91jd6sf6cfh-lua-5.3.6-env/share/lua/5.3/cjson
```
### Additional context

Related issue: https://github.com/NixOS/nixpkgs/issues/169229

`$LUA_PATH` setup:
```
# ------------------------------------------------------------------------------------
# The C-code for this binary wrapper has been generated using the following command:
makeCWrapper '/nix/store/lxgpjadlaimcbc4i4sz5806z132dqg8j-lua-5.3.6/bin/lua' \
    --set-default 'LUA_PATH' ';;' \
    --suffix 'LUA_PATH' ';' '/nix/store/f392f68bh95j6mz8hz2lx91jd6sf6cfh-lua-5.3.6-env
/share/lua/5.3/?.lua;/nix/store/f392f68bh95j6mz8hz2lx91jd6sf6cfh-lua-5.3.6-env/share/l
ua/5.3/?/init.lua' \
    --set-default 'LUA_CPATH' ';;' \
    --suffix 'LUA_CPATH' ';' '/nix/store/f392f68bh95j6mz8hz2lx91jd6sf6cfh-lua-5.3.6-en
v/lib/lua/5.3/?.so'
# (Use `nix-shell -p makeBinaryWrapper` to get access to makeCWrapper in your shell)
# ------------------------------------------------------------------------------------
```
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.43, NixOS, 22.11 (Raccoon), 22.11.20220531.692517b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-21.05"`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/179180
