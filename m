From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: add phpPackage option
Date: Sun, 10 Jan 2021 12:50:02 +0000
Message-ID: <108872.c757471107@nixpkgs.nixlore.dev>
In-Reply-To: <108872@nixpkgs.nixlore.dev>
References: <108872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108872#issuecomment-757471107
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would be the easiest:

```
pkgs.php74.withExtensions ({ enabled, all }: enabled ++ with all; [ extraPackages ])

extraPackages = [ bz2 pdlib ]
```

> The latter pattern also allows us to disable certain extensions, which may be what the users wants

If we can't think about a usecase right now we should ignore it. If someone has a really good argument to add it we can always revisit it.
