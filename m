From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpunit: init at 10.0.11
Date: Mon, 20 Feb 2023 10:01:39 +0000
Message-ID: <217207.c1436667645@nixpkgs.nixlore.dev>
In-Reply-To: <217207@nixpkgs.nixlore.dev>
References: <217207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217207#issuecomment-1436667645
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why do we need this? Isn't phpunit pretty dependent on the underlying test framework and thus to be installed with composer?

This is a legitimate question, I asked myself the same when I started working with Nix.

IMHO, none of the already packaged PHP Packages (_hear: package that are installable with `composer`_)  should be in Nix but since there are already some of them (PHPStan, Psalm, GrumPHP, PHPMD, Magerun, PDepend, etc etc), I believe PHPUnit could also be packaged.

I think this could be mitigated since these tools are being provided as a PHAR and therefore considered a arbitrary binary program. This is the reason why I suggested to move them in `pkgs/development/tools/misc/` instead.
