From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: add phpPackage option
Date: Sun, 10 Jan 2021 13:02:34 +0000
Message-ID: <108872.c757472879@nixpkgs.nixlore.dev>
In-Reply-To: <108872@nixpkgs.nixlore.dev>
References: <108872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108872#issuecomment-757472879
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also the first is pinning php to 74 which is not ideal.

You can drop the `74` to always use the latest version, i.e. just write

```
php.withExtensions ({ enabled, all }: enabled ++ [ all.pdlib all.bz2 ])
```

instead.

I do however agree that, if it's unnecessary to configure the version of PHP used, it would be better to only allow additional extensions to be specified.

>This would be the easiest:
>```
>pkgs.php74.withExtensions ({ enabled, all }: enabled ++ with all; [ extraPackages ])
>
>extraPackages = [ bz2 pdlib ]
>```

That won't work, though; you'll get an undefined variable error when nix is trying to evaluate `bz2` or `pdlib`, since they're not in scope. They have to be passed as an argument to a function; i.e. the argument to the option will have to be a lambda with one argument, the set of valid extensions.
