From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php-parallel-lint: fix build
Date: Mon, 07 Nov 2022 17:51:37 +0000
Message-ID: <200049.c1305975537@nixpkgs.nixlore.dev>
In-Reply-To: <200049@nixpkgs.nixlore.dev>
References: <200049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200049#issuecomment-1305975537
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shyim yes I saw that in the release notes but I was wondering why nix spit out that warning.  After thinking about it again I understand that nix-review will build all versions of the derivation. And as `pkgs.php` is `pkgs.php81` the naive `nix build .#php.packages.php-parallel-lint` succeeds but   `nix build .#php80.packages.php-parallel-lint` produces the above error.

PS: without this PR both versions are broken so this is still an improvement.
