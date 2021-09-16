From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] use buildcatrust to generate trust stores
Date: Thu, 16 Sep 2021 20:12:57 +0000
Message-ID: <136777.rc710442441@nixpkgs.nixlore.dev>
In-Reply-To: <136777.rc703501884@nixpkgs.nixlore.dev>
References: <136777@nixpkgs.nixlore.dev> <136777.rc703501884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136777#discussion_r710442441
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/cacert/default.nix b/pkgs/data/misc/cacert/default.nix
> @@ -1,123 +1,211 @@
> [...]
> -  certdata2pem = fetchurl {
> -    name = "certdata2pem.py";
> -    urls = [
> -      "https://salsa.debian.org/debian/ca-certificates/raw/debian/20170717/mozilla/certdata2pem.py"
> -      "https://git.launchpad.net/ubuntu/+source/ca-certificates/plain/mozilla/certdata2pem.py?id=47e49e1e0a8a1ca74deda27f88fe181191562957"
> -    ];
> -    sha256 = "1d4q27j1gss0186a5m8bs5dk786w07ccyq0qi6xmd2zr1a8q16wy";
> +  isPathIntoStore = f: builtins.isString f && lib.substring 0 (lib.stringLength builtins.storeDir) f == builtins.storeDir;

Alas. Store Paths are decreed to be the literal paths `/nix/store/fooo-hash` only, and not, for instance, any files that would happen to be under directories named thusly.

This also matches /nix/store itself, though, which is probably undesirable.
