From: "carletes" <carletes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: deprecate vendorSha256 attribute
Date: Wed, 31 Jan 2024 18:48:27 +0000
Message-ID: <259999.rc1473312084@nixpkgs.nixlore.dev>
In-Reply-To: <259999.patch.0d8938a16c43@nixpkgs.nixlore.dev>
References: <259999@nixpkgs.nixlore.dev> <259999.patch.0d8938a16c43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259999#discussion_r1473312084
X-GitHub-Login: carletes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -297,6 +297,7 @@ let
>      } // meta;
>    });
>  in
> +lib.warnIf (args' ? vendorSha256) "`vendorSha256` is deprecated. Use `vendorHash` instead"

Are we not missing a third argument to `warnIf`, as its docstring says? After I've updated `nixpkgs` in the flake definition where I keep my NixOS configuration, I get an error whenever I run `nixos-rebuild switch --flake . --show-trace`:

[nixos-rebuild-switch-flake-dot-show-trace.txt](https://github.com/NixOS/nixpkgs/files/14115855/nixos-rebuild-switch-flake-dot-show-trace.txt)
