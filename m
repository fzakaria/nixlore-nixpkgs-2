From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luaPackages.lgi fails to find cairo
Date: Thu, 13 Jun 2024 13:59:06 +0000
Message-ID: <139159.c2165760200@nixpkgs.nixlore.dev>
In-Reply-To: <139159@nixpkgs.nixlore.dev>
References: <139159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139159#issuecomment-2165760200
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@blurgyy and @pinpox , it appears that the problem is that the GObject typelib file has been moved from `gobject-introspection` to `glib` in NixOS 24.05.

gobject-introspection 1.80 does not have the Gio, GLib, GModule and GObject typelib files: they are all in the `glib` package.

I am not 100% sure of *why* lgi does not find it because both packages are in lgi's `buildInputs`

https://github.com/NixOS/nixpkgs/blob/3f6e6d19c2ce6c4c62eb75c452bf01e8e3b96efa/pkgs/development/lua-modules/overrides.nix#L221-L224

Maybe they should be `propagatedBuildInputs`, but that would make the derivation probably too big.

I tried a very dirty workaround by adding GLib's girepository to the `GI_TYPELIB_PATH` env var like below

``` shell
GI_TYPELIB_PATH=${lib.getLib flakePkgs.gobject-introspection}/lib/girepository-1.0:${lib.getLib flakePkgs.glib}/lib/girepository-1.0/
export GI_TYPELIB_PATH
```

And with this the below Lua script works

``` lua
ffi = require 'lgi.ffi'
print("FFI")
print(ffi.types.boolean)  -- userdata: 0x4750f8
print("DONE")
```

It may be worth opening a brand new issue about this though.
