From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.phpfpm` creates a master process for every pool
Date: Mon, 01 Feb 2021 15:34:07 +0000
Message-ID: <111570.c770944352@nixpkgs.nixlore.dev>
In-Reply-To: <111570@nixpkgs.nixlore.dev>
References: <111570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111570#issuecomment-770944352
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was a conscious decision for isolation. Each pool can have it's own version of `php` and it's own `php.ini`. The NixOS `phpfpm` module is fairly opinionated and likely to become more opinionated in the future.

In the past I have written a separate `services.php-fpm` module which is not opinionated at all and directly follows upstream intentions like you are mentioning.

I think it might be a challenge to merge both of these behaviours into a single module, especially given the intention to switch the `phpfpm` module to run without `root` privileges.

I'll give this some thought and at some point when I have time I'll try to find the module and post it for your consideration.
