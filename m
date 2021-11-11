From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/setup: tell libtool about library paths
Date: Thu, 11 Nov 2021 19:47:38 +0000
Message-ID: <144749.r804160064@nixpkgs.nixlore.dev>
In-Reply-To: <144749@nixpkgs.nixlore.dev>
References: <144749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144749#pullrequestreview-804160064
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

So in general, at least `nix build github:alyssais/nixpkgs/libtool-static#pkgsStatic.util-linuxMinimal` works. Tested some random tools and they run fine too.

Also built:
- `nix build github:alyssais/nixpkgs/libtool-static#pkgsStatic.sqlite`
- `nix build github:alyssais/nixpkgs/libtool-static#pkgsStatic.openldap` (failure on cyrus-sasl, undefined reference to openssl symbol OPENSSL_init_crypto)
- 

Still building:
- `nix build github:alyssais/nixpkgs/libtool-static#pkgsStatic.glib` (libselinux failed with (I think) a mismatch between shared and static builds)


(I just grepped some random packages that had libtool in them and looked interesting-ish. Not sure how useful it is, but here we are :).)

I guess this is ok, but I don't feel that qualified to validate this. So you might want to get another pair of eyes than me :+1:.

Reviewed-by: Mindavi <Mindavi@users.noreply.github.com>
