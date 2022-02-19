From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: init at 1.8.0
Date: Sat, 19 Feb 2022 15:48:22 +0000
Message-ID: <99330.rc810507314@nixpkgs.nixlore.dev>
In-Reply-To: <99330.rc799021629@nixpkgs.nixlore.dev>
References: <99330@nixpkgs.nixlore.dev> <99330.rc799021629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99330#discussion_r810507314
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jdt-language-server/default.nix b/pkgs/development/tools/jdt-language-server/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +
> +  installPhase =
> +    let
> +      # The application ships with config directories for linux and mac
> +      configDir = if stdenv.isDarwin then "config_mac" else "config_linux";
> +      # The application will store it's data here. Note especially the escaping so
> +      # that the env vars are interpreted at runtime and not during installPhase.
> +      runtimePath = "\\\${XDG_CACHE_HOME:-\\$HOME/.cache}/jdt-language-server";

@MrcJkb Thanks for the tip I was not aware. This solves for the option `-configuration "${runtimePath}/config"` and I could instead do `-configuration $out/share/config`, but it does not solve for `-data "${runtimePath}/data$PWD"`. How would you recommend storing the per-project runtime data?
