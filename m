From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpbench: init at 1.2.14
Date: Sun, 17 Sep 2023 09:09:21 +0000
Message-ID: <255253.c1722431343@nixpkgs.nixlore.dev>
In-Reply-To: <255253@nixpkgs.nixlore.dev>
References: <255253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255253#issuecomment-1722431343
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Otherwise there's no guarantees that anyone that downloads the tag of that release can reproduce the same composer dependencies
> 
> The [PHAR](https://github.com/phpbench/phpbench/releases/tag/1.2.14) file already achieves this and is auto-published on release.

Correct, however, nixpkgs always opt for building packages from source. Using the `phar` isn't building it from source. And since we now have our new fancy builder for composer projects pioneered by @drupol. We kinda want to migrate to using that since it follows best practices for how packages are built.

> It's the same difference but if I want a `composer.lock` then I'll need to have the CI build commit the lock file back to the repo (or build the lock file on my local machine where it is possible that I introduce environment-specific constraints, or I just plain forget to update it or similar).

I would say it's best practices to have it commited to the repository at all times, how else would you synchronize exact versions of dependencies between different contributors to the project or do you expect to just use "latest within version constraint"? That's not reproducible and error-prone due to reasons I've already mentioned.

This is not about CI.

However, this is up to you and I'm not here to run your project for you :slightly_smiling_face: 

> > we'd have to provide phpbench for each PHP version, with extensions and all
> 
> I'm sceptical of this approach vs. letting `composer` handle PHP tooling for the PHP project though (if necessary using `composer-bin` plugin or similar) - but I haven't quite gotten round to using NixOS 100% for local dev envs,

I'm not talking about composer dependencies, I'm talking about PHP extensions, such as `pdo`, `pdo_mysql`, `imagick`, `xdebug` and so on.

The only way to manage extensions for PHP in nix is to use our `buildEnv` (`withExtensions` is a shorthand for just extensions), it's documented in full here: https://nixos.org/manual/nixpkgs/unstable/#sec-php

Here's a short example:

PHP in nix doesn't come by default with imagick, if you want imagick you can get it by having this extension of PHP:
```nix
{
  # For specific versions
  php81 = php81.withExtensions ({ enabled, all }: enabled ++ [ all.imagick ]);
  php82 = php82.withExtensions ({ enabled, all }: enabled ++ [ all.imagick ]);
  php83 = php83.withExtensions ({ enabled, all }: enabled ++ [ all.imagick ]);

  # For default version (currently 8.2)
  php = php.withExtensions ({ enabled, all }: enabled ++ [ all.imagick ]);

  # Get composer with imagick and redis installed for PHP 8.1
  composer-imagick-redis = (php81.withExtensions ({ enabled, all }:
    enabled ++ [ all.imagick all.redis ])).packages.composer;
}
```

We went through a great amount of effort a couple of years back to build **every** built in PHP extension as a separate package so we can binary cache it per package per php version. This makes it possible to have a super minimal PHP version as base and then compose a package with any combination of extensions within seconds since there's no compile time, just a config file that needs to be built.

So I wouldn't worry about having it as a PHP version dependent package, that's how we package PHP programs that are version dependent.

> I guess if you can configure f.e. a `flake.nix` for your project and specify the `develop` env, and customise the PHPBench install etc it can be pretty useful (and possibly allow you to have multiple PHPBench installs with different environments?).

This is exactly right, that's why we did all this work :slightly_smiling_face:
