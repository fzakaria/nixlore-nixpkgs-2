From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule doesn't correctly parse CFLAGS from dependencies
Date: Thu, 16 Mar 2023 00:48:59 +0000
Message-ID: <221375.c1471102910@nixpkgs.nixlore.dev>
In-Reply-To: <221375@nixpkgs.nixlore.dev>
References: <221375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221375#issuecomment-1471102910
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should work if you add `proxyVendor = true;` and re-create the `vendorHash`.

Bulrb from the module.. module ( :D ): 
> Whether to fetch (go mod download) and proxy the vendor directory.
> This is useful if your code depends on c code and go mod tidy does not
> include the needed sources to build or if any dependency has case-insensitive
> conflicts which will produce platform dependant `vendorHash` checksums.
