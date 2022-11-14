From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/doc: render option values using `lib.generators.toPretty`
Date: Mon, 14 Nov 2022 15:12:18 +0000
Message-ID: <199363.rc1021663830@nixpkgs.nixlore.dev>
In-Reply-To: <199363.patch.e19a89921ef9@nixpkgs.nixlore.dev>
References: <199363@nixpkgs.nixlore.dev> <199363.patch.e19a89921ef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199363#discussion_r1021663830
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

won't this now also copy all of `nixos/doc`? the `.nix` suffix filter was in there specifically to not copy large amounts of documentation that aren't necessary for the options build.
