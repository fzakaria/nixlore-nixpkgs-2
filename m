From: "yipengsun" <yipengsun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luaPackages.vicious: Missing Dependencies
Date: Thu, 10 Feb 2022 15:34:29 +0000
Message-ID: <158245.c1035061921@nixpkgs.nixlore.dev>
In-Reply-To: <158245@nixpkgs.nixlore.dev>
References: <158245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158245#issuecomment-1035061921
X-GitHub-Login: yipengsun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now, I think the problem is: We can't specify optional dependencies for `lua` packages such that they can be turned on/off easily in an overlay, at least to my knowledge.

By easy, I mean something like this:

```nix
final: prev: {
  lua5_3 = prev.lua5_3.override {
    packageOverrides = luafinal: luaprev: {
      vicious = luaprev.toLuaModule prev.lua5_3.packages.vicious {
        enableAlsaUtils = false;
        enableCmus = true;
        enableNotmuch = true;
      }; 
    };
  };
}
```

In this case I'd say some of the optional dependencies can be on by default, like `alsa-utils` (If you use `pulseaudio`, you probably already have it), some like `cmus` and `notmuch` can default to off indeed.
