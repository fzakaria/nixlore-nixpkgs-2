From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages: fix plenary rockspec
Date: Sat, 14 Aug 2021 13:49:50 +0000
Message-ID: <133785.c898896994@nixpkgs.nixlore.dev>
In-Reply-To: <133785@nixpkgs.nixlore.dev>
References: <133785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133785#issuecomment-898896994
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about adding something like this

```nix
plenary-nvim = super.plenary-nvim.override ({
    knownRockspec = "${super.plenary-nvim.src}/plenary.nvim-scm-1.rockspec";
  }); 
```

to pkgs/development/lua-modules/overrides.nix

This would ensure that the rockspec and src are always in sync.
