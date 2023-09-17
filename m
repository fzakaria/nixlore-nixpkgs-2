From: "dantleech" <dantleech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpbench: init at 1.2.14
Date: Sun, 17 Sep 2023 15:22:55 +0000
Message-ID: <255253.c1722500639@nixpkgs.nixlore.dev>
In-Reply-To: <255253@nixpkgs.nixlore.dev>
References: <255253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255253#issuecomment-1722500639
X-GitHub-Login: dantleech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now we're getting into the weeds here

So I think it makes sense now. By [default](https://getcomposer.org/doc/articles/composer-platform-dependencies.md#what-are-platform-dependencies) composer will use the current PHP interpreters version to resolve packages, but you can override this with by [declaring the platform](https://getcomposer.org/doc/06-config.md#platform), so in theory that should produce reproducible lock file, in this case I guess I should set it to 7.4 (or give the package a long-overdue bump to PHP 8.0 or 8.1). I should probably also set an upper limit on the supported PHP version (i.e. `<8.3`)
