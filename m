From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.luasnip: rename to LuaSnip
Date: Mon, 20 Mar 2023 05:29:04 +0000
Message-ID: <221781.c1475646549@nixpkgs.nixlore.dev>
In-Reply-To: <221781@nixpkgs.nixlore.dev>
References: <221781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221781#issuecomment-1475646549
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> before we figure out how to normalize attribute names in the update script.

Looks like it's easy. We just need to change

```py
    @property
    def normalized_name(self) -> str:
        return self.name.replace(".", "-")
```

to

```py
    @property
    def normalized_name(self) -> str:
        return self.name.replace(".", "-").lower()
```

but we need to add many alias.
