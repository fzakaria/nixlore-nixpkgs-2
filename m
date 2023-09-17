From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpbench: init at 1.2.14
Date: Sun, 17 Sep 2023 06:47:47 +0000
Message-ID: <255253.c1722408041@nixpkgs.nixlore.dev>
In-Reply-To: <255253@nixpkgs.nixlore.dev>
References: <255253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255253#issuecomment-1722408041
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dantleech Ideally I'd say that each release should come with a `composer.lock` that is considered a blessed state of that release. Otherwise there's no guarantees that anyone that downloads the tag of that release can reproduce the same composer dependencies. Not providing a `composer.lock` is like telling everyone to run `composer update` to get the deps. Then you may get incompatible dependencies depending on upstream, what if they broke something in a minor or patch version?

For the other consideration, this means that we'd have to provide `phpbench` for each PHP version, with extensions and all. This is something we easily can do. We just have to move it from the `phpbench` attribute to a `php.packages.phpbench` attribute because then the user can select which php version to use and also use a build environment for that to customize it with extensions and configs.
