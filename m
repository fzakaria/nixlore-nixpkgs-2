From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: init at 1.8.0
Date: Tue, 22 Feb 2022 22:26:51 +0000
Message-ID: <99330.rc812412145@nixpkgs.nixlore.dev>
In-Reply-To: <99330.rc799021629@nixpkgs.nixlore.dev>
References: <99330@nixpkgs.nixlore.dev> <99330.rc799021629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99330#discussion_r812412145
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

See [most recent change](https://github.com/NixOS/nixpkgs/compare/a87a0389497da96ac14fc927a0306bdfb4aca6a8..02859e85bad35b5ec1832fc8008d7ffdec0e279d) where I moved `-data` to a caller-specified option
