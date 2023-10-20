From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: refactor, add module and test
Date: Fri, 20 Oct 2023 14:34:12 +0000
Message-ID: <254813.rc1367061745@nixpkgs.nixlore.dev>
In-Reply-To: <254813.rc1367015546@nixpkgs.nixlore.dev>
References: <254813@nixpkgs.nixlore.dev> <254813.rc1367015546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254813#discussion_r1367061745
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/rosenpass.nix b/nixos/modules/services/networking/rosenpass.nix
> @@ -0,0 +1,208 @@
> [...]
> +, pkgs
> +, ...
> +}:
> +let
> +  inherit (lib) getExe mdDoc mkIf;
> +  inherit (lib.attrsets) attrValues filterAttrsRecursive;
> +  inherit (lib.lists) concatMap filter flatten map optional;
> +  inherit (lib.strings) concatLines;

Not as easy as that: There's no `lib.map`, while there is `lib.lists.map`. Similar story for `lib.types.*`. But I get your point, I'll make this change.
