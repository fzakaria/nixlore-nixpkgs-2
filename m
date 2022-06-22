From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Wed, 22 Jun 2022 17:36:36 +0000
Message-ID: <177578.rc904061399@nixpkgs.nixlore.dev>
In-Reply-To: <177578.rc901156929@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.rc901156929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r904061399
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

Oh, do you mean have `sconsFlagSet` require all the attribute values to already be strings, so that we don't have to use `toSconsValue` to convert them into strings?  If so, that would simplify the logic for determining `sconsFlags`, but it would be less ergonomic for when the `sconsFlagSet` is actually defined, and I'd rather favor the simplicity of usage over the simplicity of implementation.  I'll see if I can think of a way to simplify this, though, but not sure if I can.
