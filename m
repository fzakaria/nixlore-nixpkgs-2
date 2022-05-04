From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.openswoole: init at 4.11.1
Date: Wed, 04 May 2022 13:14:50 +0000
Message-ID: <168149.r961826750@nixpkgs.nixlore.dev>
In-Reply-To: <168149@nixpkgs.nixlore.dev>
References: <168149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168149#pullrequestreview-961826750
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

So I've managed to locally build these three variations locally:
```
nix-build -E '(import ./. {}).php74.withExtensions ({ all, enabled }: [ all.openswoole ])'
nix-build -E '(import ./. {}).php80.withExtensions ({ all, enabled }: [ all.openswoole ])'
nix-build -E '(import ./. {}).php81.withExtensions ({ all, enabled }: [ all.openswoole ])'
```

and to get PHP to load openswoole `./result/bin/php -m`:
```
[PHP Modules]
Core
date
hash
libxml
openswoole
pcre
Phar
Reflection
SPL
standard
xml

[Zend Modules]

```

on all of these three versions of PHP. So now it seems to work well! :slightly_smiling_face: 

Of course we encourage to run tests, however it's not a strict requirement and if the test suite is tricky to run without networking or tricky to disable specific tests that requires networking. I'd say that we can skip it.

For me this is good enough to merge at least.

Reviewed-by: etu <etu@users.noreply.github.com>
