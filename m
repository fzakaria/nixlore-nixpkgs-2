From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.gi-adwaita build stuck
Date: Mon, 11 Apr 2022 23:01:38 +0000
Message-ID: <164686.c1095672544@nixpkgs.nixlore.dev>
In-Reply-To: <164686@nixpkgs.nixlore.dev>
References: <164686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164686#issuecomment-1095672544
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying with `nix develop nixpkgs#haskellPackages.gi-adwaita` and `genericBuild`, then looking in `$NIX_BUILD_TOP/package.conf.d`, I see an entry for `gi-gtk-3.0.38` which is clearly wrong and would explain at least the duplicate type warnings, if not the hang during build.

There is a separate derivation for `gi-gtk_4_0_5` that `gi-adwaita` should depend on instead.
