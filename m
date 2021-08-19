From: "gpanders" <gpanders@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim compiles against Lua 5.1 instead of luajit on aarch64-darwin
Date: Thu, 19 Aug 2021 02:22:40 +0000
Message-ID: <128959.c901558276@nixpkgs.nixlore.dev>
In-Reply-To: <128959@nixpkgs.nixlore.dev>
References: <128959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128959#issuecomment-901558276
X-GitHub-Login: gpanders
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been messing around with this for a few days without much success, but I do think that compiling with openresty-luajit does work (at least, luarocks builds successfully and the error in question with `luarocks.core.hardcoded` goes away). I am utterly lost in the maze of Nix abstractions though and don't know the best way to do this. I've tried using overlays to set LuaJIT to be the openresty version which seems to half work, but when I try and build neovim it's still using the version of luarocks built with LuaJIT 2.1.

Can someone who knows their way around Nix a little better take a deeper look into this?

**EDIT:** I got it to work! I'm using the following overlay:

```nix
final: prev:

rec {
  luajit = (prev.luajit.overrideAttrs(oldAttrs: rec {
    version = "2.1-20210510";
    src = final.fetchFromGitHub {
      owner = "openresty";
      repo = "luajit2";
      rev = "v${version}";
      sha256 = "sha256:1h21w5axwka2j9jb86yc69qrprcavccyr2qihiw4b76r1zxzalvd";
    };
  })).override {
    self = luajit;
    isStable = true;
  };

  neovim-unwrapped = (prev.neovim-unwrapped.override {
    lua = final.luajit;
  }).overrideAttrs(oldAttrs: rec {
    version = "master";
    src = final.fetchFromGitHub {
      owner = "neovim";
      repo = "neovim";
      rev = "${version}";
      sha256 = "sha256:0zlj87rinzwwb7f929p7mxrnwm3a81rjzv2izwhm32hjaajgmanj";
    };
  });
}
```

This issue https://github.com/NixOS/nixpkgs/issues/60469 helped me figure out why my overriden value of `luajit` wasn't applying to the packages. I had to add `self = luajit;` to the override function.
