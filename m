From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/doc: render option values using `lib.generators.toPretty`
Date: Thu, 01 Dec 2022 17:48:36 +0000
Message-ID: <199363.rc1037406486@nixpkgs.nixlore.dev>
In-Reply-To: <199363.rc1021663830@nixpkgs.nixlore.dev>
References: <199363@nixpkgs.nixlore.dev> <199363.rc1021663830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199363#discussion_r1037406486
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

I think we should avoid bothering module authors with this implementation detail as much as possible, so I went with excluding `doc`. The resulting store path weighs 13.5 MiB, of which 12.6 MiB are .nix files.
