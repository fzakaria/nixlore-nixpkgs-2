From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: failing upgrade from 22.0.0.11 to 22.1.0.1: Updates between multiple major versions and downgrades are unsupported
Date: Thu, 26 Aug 2021 09:37:23 +0000
Message-ID: <135544.c906251032@nixpkgs.nixlore.dev>
In-Reply-To: <135544@nixpkgs.nixlore.dev>
References: <135544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135544#issuecomment-906251032
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Meanwhile, I'd like to try to install the 22.0.0 version I was using in the container before the upgrade of the nextcloud22 nixpkg in NixOS 21.05; I guess this should work since the database has not been upgraded and the service should start as before the package upgrade from 22.0.0 to 22.1.0 AFAIU.

It should, but I'm not 100% sure either. In case you haven't done it already (or doing it automatically), this is the friendly reminder to make some backups now :) 

> Is it possible to do this using a pkgs.nextcloud22.overrideAttrs variable in my container config?

The following approaches should be possible:

* `git revert 8d3bc3ae55f70ac9eb0e905d1e54ab6200166dc5` in your local checkout of `release-21.05` and deploy using this checkout
* `pkgs.nextcloud22.overrideAttrs (old: rec { name = "nextcloud-${version}"; version = "22.0.0"; src = { pkgs.fetchurl { url = "..."; sha256 = "..."; }; })`

As hash, just use the one from f8b79de69efe236496f4f7ce29517e98255a0078 :)
