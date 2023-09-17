From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpbench: init at 1.2.14
Date: Sun, 17 Sep 2023 12:26:02 +0000
Message-ID: <255253.c1722465917@nixpkgs.nixlore.dev>
In-Reply-To: <255253@nixpkgs.nixlore.dev>
References: <255253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255253#issuecomment-1722465917
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the problem becomes how to ensure that the `.lock` file is generated in an enviornment that guarantees it will work on all supported versions of PHP?

You as a project will have to decide which versions of PHP you support, this can be defined in your `composer.json`. This is something that I see that you already have done: https://github.com/phpbench/phpbench/blob/master/composer.json#L21, this is defined to match 7.4.* and 8.*.* (https://semver.madewithlove.com/?package=php&constraint=%5E7.4+%7C%7C+%5E8.0).

> if I "just commit the lock file" it will be, by default, based on whatever constriants are in my environment (i.e. my PHP version if nothing else).

Now we're getting into the weeds here and I'm pretty confident that that's not how it works... but now I'm not 100% sure. I'm pretty sure that a `composer update` with PHP 8.1 and PHP 8.2 will install the exact same dependencies even if some dependency has newer versions that may require 8.2. But I'm... again. Not a 100% confident here.

> if I commit the lock file that was updated PHP 8.2 and NixOS packages it with PHP 8.0 that's not necessarily going to work as it could include newer versions of packages that depend on 8.2.

This is something we can handle in nixpkgs though, and already have cases for.

Sure, we do generate the `phpXY.packages.*` from the same file so... as a base, every package is automatically added for every supported PHP version. However, we do acknowledge that this may not be the case in practice.

So what we can do is like we do with the `blackfire` extension that doesn't work with PHP 8.3.0RC1, we just put a condition to exclude it depending on PHP version: https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/php-packages.nix#L228-L230

We can do the same for tools/packages :slightly_smiling_face: So if a tool is only supporting certain versions of PHP we can accommodate for that. 🙂

> Depending on the maintainer or the individual contributors to remember to generate the lock file correctly is error prone, so it needs to be automated, which is ... probably fine but requires additional effort.

My experience with composer for the past 10 years and the lock files is that it's fine to use lock files even from older versions (not sure about newer) of composer. I think, like once they have changed the lock-file format and it didn't break use with newer versions of composer. So it's in my experience very reliable. They have changed datetime formats and such as well some times. However it's been minimal and fine.

I'm not here to convince you to change your development practices though.

> In summary - I think it's more effort than just committing the lock file.

Do `phpbench` have some subcommand that can be used to test if it's happy with it's environment it's running in? Like make sure dependencies loads and such?

I haven't used `phpbench` myself, but I'm thinking if something exists along the lines `phpbench diagnose` (similar to `composer diagnose`)?

Because then we, in nixpkgs, could automate the update of our `composer.lock` when we update to the latest version and we could add a `testPhase` to the package that gets executed with every build. Then we can ensure the package works with every version that we provide, if it then fails in our CI we can catch it and look into it :slightly_smiling_face:
