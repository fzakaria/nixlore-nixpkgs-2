From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: set PHP_INI_SCAN_DIR only when not provided
Date: Wed, 02 Feb 2022 09:21:46 +0000
Message-ID: <157287.c1027736072@nixpkgs.nixlore.dev>
In-Reply-To: <157287@nixpkgs.nixlore.dev>
References: <157287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157287#issuecomment-1027736072
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One other solution would be to configure the path using `--with-config-file-scan-dir`

Interesting flag!

> but I'm not quite sure how to get the path of ` /nix/store/*-php-with-extensions-*/lib` in `configureFlags`

I'm thinking we... can't... One thing is that I'm not sure it's possible, for the other thing, it would bust the cache for *everything*.

This is because we build the minimal PHP without a lot of extensions enabled. Then we wrap that in the `php-with-extensions` derivation which gets it's own store path and links back to the minimal one. This way we can cache all extensions and the base php separately and the `php-with-extensions` has no real building or compiling to do since it's just a matter of a config file and some wrappers.
