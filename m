From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: fix build on Darwin
Date: Fri, 14 Aug 2020 13:42:04 +0000
Message-ID: <95364.c674080983@nixpkgs.nixlore.dev>
In-Reply-To: <95364@nixpkgs.nixlore.dev>
References: <95364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95364#issuecomment-674080983
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this is luarocks still breaking the symlinks. It’s filesystem enumeration order dependent, so breaks at random. Longer comment at [#81206 (comment)](https://github.com/NixOS/nixpkgs/issues/81206#issuecomment-602150139)
> 
> Notice the symlinks aren’t alongside the library in the `lib/lua/5.1` directory.
> 
> ```
> $ tree -l $(nix-build -A luajit.pkgs.luv.libluv) 
> /nix/store/dfllmqilrddan563d953ph6xy6xhl2sz-luajit-2.1.0-2020-08-05-luv-1.30.0-0
> ├── include
> │   └── luv
> │       ├── lhandle.h
> │       ├── lreq.h
> │       ├── luv.h
> │       └── util.h
> ├── lib
> │   └── lua
> │       └── 5.1
> │           └── libluv.1.30.0.dylib
> ├── luv-1.30.0-0-rocks
> │   ├── luv
> │   │   └── 1.30.0-0
> │   │       ├── doc
> │   │       │   ├── LICENSE.txt
> │   │       │   ├── README.md
> │   │       │   └── docs.md
> │   │       ├── lib
> │   │       │   ├── libluv.1.dylib -> libluv.1.30.0.dylib
> │   │       │   └── libluv.dylib -> libluv.1.dylib
> │   │       ├── luv-1.30.0-0.rockspec
> │   │       └── rock_manifest
> │   └── manifest
> └── nix-support
>     └── propagated-build-inputs
> 
> 11 directories, 14 files
> ```

Agreed, that's what I'm seeing.

My current idea is to work around this by not relying on symlinks but instead computing what the library name should be:

```nix
  luv = lua.pkgs.luv;
  luvpath = with builtins ; if stdenv.isDarwin
    then "${luv.libluv}/lib/lua/${lua.luaversion}/libluv.${head (match "([0-9.]+).*" luv.version)}.dylib"
    else "${luv}/lib/lua/${lua.luaversion}/luv.so";
```

On Darwin `10.14.6` this gives:

```nix
/nix/store/jpzxw0ahvrg7yl6gf68k41i3lvaybmj7-lua5.2-luv-1.30.0-0/lib/lua/5.2/libluv.1.30.0.dylib
```

... which is referencing the non-symlinked portion of the tree:

```
/nix/store/jpzxw0ahvrg7yl6gf68k41i3lvaybmj7-lua5.2-luv-1.30.0-0
...
├── lib
│   └── lua
│       └── 5.2
│           └── libluv.1.30.0.dylib
...
```

My guess is that this would make this less fragile in the long-run?

Also, I am uncertain of the difference between:

- `luajit.pkgs.luv.libluv`
- `lua.pkgs.luv.libluv`

... they don't evaluate to the same derivation on my machine
