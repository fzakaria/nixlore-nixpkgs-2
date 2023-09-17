From: "dantleech" <dantleech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpbench: init at 1.2.14
Date: Sun, 17 Sep 2023 08:35:31 +0000
Message-ID: <255253.c1722425358@nixpkgs.nixlore.dev>
In-Reply-To: <255253@nixpkgs.nixlore.dev>
References: <255253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255253#issuecomment-1722425358
X-GitHub-Login: dantleech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Otherwise there's no guarantees that anyone that downloads the tag of that release can reproduce the same composer dependencies

The [PHAR](https://github.com/phpbench/phpbench/releases/tag/1.2.14) file already achieves this and is auto-published on release. It's the same difference but if I want a `composer.lock` then I'll need to have the CI build commit the lock file back to the repo (or build the lock file on my local machine where it is possible that I introduce environment-specific constraints, or I just plain forget to update it or similar). 

> we'd have to provide phpbench for each PHP version, with extensions and all

I'm sceptical of this approach vs. letting `composer` handle PHP tooling for the PHP project though (if necessary using `composer-bin` plugin or similar) - but I haven't quite gotten round to using NixOS 100% for local dev envs, I guess if you can configure f.e. a `flake.nix` for your project and specify the `develop` env, and customise the PHPBench install etc it can be pretty useful (and possibly allow you to have multiple PHPBench installs with different environments?).
