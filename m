From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_soupault:_4.4.0_=E2=86=92_4.5.0?=
Date: Tue, 11 Apr 2023 13:32:32 +0000
Message-ID: <225735.rc1162824744@nixpkgs.nixlore.dev>
In-Reply-To: <225735.rc1162811070@nixpkgs.nixlore.dev>
References: <225735@nixpkgs.nixlore.dev> <225735.rc1162811070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225735#discussion_r1162824744
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/soupault/default.nix b/pkgs/tools/typesetting/soupault/default.nix
> @@ -22,19 +21,30 @@ ocamlPackages.buildDunePackage {
> [...]
> +      buildInputs = (old.buildInputs or [ ]) ++ (with ocamlPackages; [
> +        camlp-streams
> +      ]);
> +      src = builtins.fetchTarball {
> +        url = "https://github.com/aantron/lambdasoup/archive/refs/tags/${version}.tar.gz";
> +        sha256 = "04jd0rjjqcrzm0w490v2bg0bsyps9qgaw63q0fybp474kcvj369x";
> +      };
> +    }))

https://github.com/NixOS/nixpkgs/pull/225735#issuecomment-1503225063

I don't know how to maintain the large OCaml eco in Nixpkgs and it'll need to slowly get updated to be 5.x-compatible, but I need to do this to unblock this package specifically. I can't compile though with the 5.x compiler because other transitive dependencies require 5.x-compatible packages as well. This `overrideAttr` makes the `dune` builder leave me alone.
