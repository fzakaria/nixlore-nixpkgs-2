From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: add phpPackage option
Date: Sun, 10 Jan 2021 12:02:53 +0000
Message-ID: <108872.c757464898@nixpkgs.nixlore.dev>
In-Reply-To: <108872@nixpkgs.nixlore.dev>
References: <108872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108872#issuecomment-757464898
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This flexibility seems worthwhile to me.
> 
> and makes it harder to understand and way easier to do something breaking.
> 
> Please compare the size of those two expressions:
> 
> ```
> pkgs.php74.withExtensions ({ enabled, all }: enabled ++ [ all.pdlib all.bz2 ])
> ```
> 
> ```
> [ bz2 pdlib ]
> ```

I'm afraid it won't be that easy. `bz2` and `pdlib` are not in scope, so it will have to be a pattern like this at least:

```
all: [ all.bz2 all.pdlib ]
```

To match the existing conventions, we could also write it as:

```
{ enabled, all }: enabled ++ [ all.pdlib all.bz2 ]
```

The latter pattern also allows us to disable certain extensions, which may be what the users wants (although I didn't have such a use case myself yet).
