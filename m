From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/doc: render option values using `lib.generators.toPretty`
Date: Mon, 14 Nov 2022 15:51:30 +0000
Message-ID: <199363.rc1021719015@nixpkgs.nixlore.dev>
In-Reply-To: <199363.rc1021663830@nixpkgs.nixlore.dev>
References: <199363@nixpkgs.nixlore.dev> <199363.rc1021663830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199363#discussion_r1021719015
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
> @@ -48,45 +47,46 @@ let
> [...]
> +            filter = let dirs = [ "lib/" "pkgs/pkgs-lib/" "nixos/" ]; in
> +              path: type: let p = lib.removePrefix (toString pkgs.path + "/") (toString path); in
> +              cleanSourceFilter path type && (
> +                if type == "directory" then
> +                  baseNameOf path != "tests" && lib.any (dir: lib.hasPrefix dir (p + "/") || lib.hasPrefix (p + "/") dir) dirs
> +                else
> +                  p == ".version" || lib.any (dir: lib.hasPrefix dir p) dirs);
> +          };

The `.nix` filtering never worked, because the check was `t == "file"` instead of `t == "regular"`, and in fact excluding non-nix files isn't possible currently because of e.g. https://github.com/NixOS/nixpkgs/blob/cecc553095ea244e516003f7e0714669afb4af70/nixos/modules/services/system/nscd.nix#L57

We could still make it work by adding a `defaultText` there, or marking that module non-cacheable, or we could just filter out directories named `doc`
