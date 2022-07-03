From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: 3.8.1 - 4.0.0
Date: Sun, 03 Jul 2022 20:19:15 +0000
Message-ID: <180012.c1173165187@nixpkgs.nixlore.dev>
In-Reply-To: <180012@nixpkgs.nixlore.dev>
References: <180012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180012#issuecomment-1173165187
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To clarify:

In `top-level/all-packages.nix`, `lua` references to `lua_5_2`:
```
  lua5 = lua5_2_compat;
  lua = lua5;
```

But yes, `darktable` is indeed using `lua5_4`.
```
  darktable = callPackage ../applications/graphics/darktable {
    lua = lua5_4;
    pugixml = pugixml.override { shared = true; };
  };
```

No action is needed indeed.
