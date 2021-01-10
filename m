From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: add phpPackage option
Date: Sun, 10 Jan 2021 11:36:08 +0000
Message-ID: <108872.c757461225@nixpkgs.nixlore.dev>
In-Reply-To: <108872@nixpkgs.nixlore.dev>
References: <108872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108872#issuecomment-757461225
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This flexibility seems worthwhile to me.

and makes it harder to understand and way easier to do something breaking.

Please compare the size of those two expressions:

``` 
pkgs.php74.withExtensions ({ enabled, all }: enabled ++ [ all.pdlib all.bz2 ])
```

```
[ bz2 pdlib ]
```

Also the first is pinning php to 74 which is not ideal.

> This option allows users to create a minimal `php` package as well as an added bonus.

Nextcloud and minimal is a good joke. I don't think you can even create a more minimal php package set with the standard installation.
