From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages: fix plenary rockspec
Date: Sat, 14 Aug 2021 18:28:52 +0000
Message-ID: <133785.c898941859@nixpkgs.nixlore.dev>
In-Reply-To: <133785@nixpkgs.nixlore.dev>
References: <133785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133785#issuecomment-898941859
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add this to your nixpkgs overlays as a workaround for now:
```Nix
self: super: {
  lua51Packages = super.lua51Packages.extend (_: lsuper: {
    plenary-nvim = lsuper.plenary-nvim.overrideAttrs (_: {
      knownRockspec = (self.fetchurl {
        url = "https://raw.githubusercontent.com/nvim-lua/plenary.nvim/master/plenary.nvim-scm-1.rockspec";
        sha256 = "08kv1s66zhl9amzy9gx3101854ig992kl1gzzr51sx3szr43bx3x";
      });
    });
  });
}
```
