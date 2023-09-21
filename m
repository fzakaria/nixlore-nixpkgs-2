From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.composer: 2.6.2 -> 2.6.3
Date: Thu, 21 Sep 2023 05:56:10 +0000
Message-ID: <256315.c1728901692@nixpkgs.nixlore.dev>
In-Reply-To: <256315@nixpkgs.nixlore.dev>
References: <256315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256315#issuecomment-1728901692
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
/nix/store/g2gsim1c8wym74cm1sw1y36ferror: 2 dependencies of derivation '/nix/store/60g9aw4dv95p4nqa6k1r2g2r2wn3nidk-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/256315

2 packages failed to build:
php82Packages.php-parallel-lint php83Packages.php-parallel-lint

17 packages built:
adminer bookstack pdepend php81Packages.composer php81Packages.php-parallel-lint php81Packages.psysh php82Packages.composer php82Packages.psysh php83Packages.composer php83Packages.psysh phpactor phpdocumentor pixelfed platformsh robo snipe-it vimPlugins.phpactor
```

However, these two build failures doesn't seem to be new. They seem to be present on current `master` as well. `php-parallel-lint` isn't migrated to the new builder yet but it can be a failure related to `composer` built on the new builder since it's a `mkDerivation` that uses `composer` as a dependency for that package.
