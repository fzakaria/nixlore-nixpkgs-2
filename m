From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Sun, 19 Jun 2022 23:02:14 +0000
Message-ID: <177578.rc901168618@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc901156929@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc901156929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r901168618
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
> @@ -65,39 +83,76 @@ stdenv.mkDerivation rec {
> [...]
> -      (lib.mapAttrsToList (k: v: "${k}=${builtins.toJSON v}") options)
> -    }"
> -  '';
> +  sconsFlags = let toSconsValue = x: if builtins.isBool x then lib.boolToString x else x; in
> +    lib.pipe self.passthru.sconsFlagSet [
> +      (lib.mapAttrsToList (k: v: "${k}=${toSconsValue v}"))
> +      (lib.concatStringsSep " ")
> +    ];

Any suggestions?
