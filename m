From: "yipengsun" <yipengsun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luaPackages.vicious: Missing Dependencies
Date: Thu, 10 Feb 2022 15:22:22 +0000
Message-ID: <158245.c1035047033@nixpkgs.nixlore.dev>
In-Reply-To: <158245@nixpkgs.nixlore.dev>
References: <158245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158245#issuecomment-1035047033
X-GitHub-Login: yipengsun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, `toLuaModule` is defined as the following:

```nix
  toLuaModule = drv:
    drv.overrideAttrs( oldAttrs: {
      # Use passthru in order to prevent rebuilds when possible.
      passthru = (oldAttrs.passthru or {}) // {
        luaModule = lua;
        requiredLuaModules = requiredLuaModules drv.propagatedBuildInputs;
      };
    });
```

So can we extend that to something like:

```nix
toLuaModule = drv: attrs: ? {} {
  # ...
}
```

So we can optionally override the inputs to `lua` packages themselves?
