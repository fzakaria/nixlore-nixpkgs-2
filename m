From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: don't use python3Minimal where it is not required
Date: Fri, 12 Jan 2024 14:28:56 +0000
Message-ID: <254773.rc1450524661@nixpkgs.nixlore.dev>
In-Reply-To: <254773.patch.e2702f5aee1b@nixpkgs.nixlore.dev>
References: <254773@nixpkgs.nixlore.dev> <254773.patch.e2702f5aee1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254773#discussion_r1450524661
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -510,14 +510,8 @@ let
> [...]
>              # make-options-doc/default.nix
> -            (let
> -                self = (pkgs.python3Minimal.override {
> -                  inherit self;
> -                  includeSiteCustomize = true;
> -                });
> -              in self.withPackages (p: [ p.mistune ]))
> +            python3.withPackages (p: [ p.mistune ])

This broke eval of various installer tests, due to missing parenthesis.

Fixed in #280511.
