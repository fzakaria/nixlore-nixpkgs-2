From: "dantleech" <dantleech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpbench: init at 1.2.14
Date: Sun, 17 Sep 2023 09:47:03 +0000
Message-ID: <255253.c1722438582@nixpkgs.nixlore.dev>
In-Reply-To: <255253@nixpkgs.nixlore.dev>
References: <255253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255253#issuecomment-1722438582
X-GitHub-Login: dantleech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for the explanations!

> I would say it's best practices to have it commited to the repository at all times

the problem becomes how to ensure that the `.lock` file is generated in an enviornment that guarantees it will work on all supported versions of PHP? if I "just commit the lock file" it will be, by default, based on whatever constriants are in my environment (i.e. my PHP version if nothing else). if I commit the lock file that was updated PHP 8.2 and NixOS packages it with PHP 8.0 that's not necessarily going to work as it could include newer versions of packages that depend on 8.2.

Depending on the maintainer or the individual contributors to remember to generate the lock file correctly is error prone, so it needs to be automated, which is ... probably fine but requires additional effort.

Saying that - I could probably run the test suite with the locked-down version of the package in all PHP versions, but that would increase the build time significantly (it already runs all the tests in multiple versions of PHP with [min and max deps](https://github.com/phpbench/phpbench/actions/runs/5591371238)). Note that for right or wrong, it's intended that PHPBench supports a wide range of constraints.

In summary - I think it's more effort than just committing the lock file.

> This is exactly right, that's why we did all this work

It's amazing stuff :tada:
