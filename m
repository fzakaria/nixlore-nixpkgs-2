From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conform: init at 0.1.0-alpha.25
Date: Thu, 02 Jun 2022 08:59:18 +0000
Message-ID: <175771.c1144621998@nixpkgs.nixlore.dev>
In-Reply-To: <175771@nixpkgs.nixlore.dev>
References: <175771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175771#issuecomment-1144621998
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > consider adding the following for a smaller binary and so `conform` version work
> 
> Would you mind clarifying what's being done here?

Sure. ldflags are flags that are passed to the linker. `-s` & `-w` will strip info only useful for development. `-s` removes the symbol table like `strip -s` does and `-w` disables DWARF debugging info

```
$ go tool link
  ...
  -s    disable symbol table
  -w    disable DWARF generation
```

`-X some/path/to.Value=something` is a way to override `vars` and is commonly used to set values used for version info

https://github.com/siderolabs/conform/blob/master/internal/version/version.go#L17-L22

With `buildGoModule` you can set `ldflags` to be an array of values like listed above
