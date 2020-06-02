From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php.extensions.mysqlnd: Fix compression support
Date: Tue, 02 Jun 2020 13:48:58 +0000
Message-ID: <89266.c637555556@nixpkgs.nixlore.dev>
In-Reply-To: <89266@nixpkgs.nixlore.dev>
References: <89266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89266#issuecomment-637555556
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I changed the patching behavior, so that `mkExtension` always patches from the PHP source root, like you did in your patch. I kept my patch, though, since it works for all versions of PHP, not only 7.4. I also feel like removing `HAVE_ZLIB` might be the way to go for upstream as well, since it's probably just a leftover from before php/php-src@ee4295b - if you specify that you want compression support enabled, the extension won't build without `zlib`, since the `PKG_CHECK_MODULES` check will fail...
