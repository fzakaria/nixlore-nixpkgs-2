From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/doc: render option values using `lib.generators.toPretty`
Date: Mon, 14 Nov 2022 16:16:10 +0000
Message-ID: <199363.rc1021765965@nixpkgs.nixlore.dev>
In-Reply-To: <199363.rc1021663830@nixpkgs.nixlore.dev>
References: <199363@nixpkgs.nixlore.dev> <199363.rc1021663830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199363#discussion_r1021765965
X-GitHub-Login: pennae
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

adding a `defaultText` sounds like the most reasonable approach. merely excluding `doc/` directories won't do quite what was expected since it'd still copy module docs files (both xml and possibly the md file they were generated from). i guess if we moved all of those to `doc/` dirs instead of having them side by side with their module filtering by dirs alone would also be fine, but that may be a bit too intrusive? dunno.

(but in the end, if the filter never worked we won't be making anything worse so it doesn't even matter that much)
