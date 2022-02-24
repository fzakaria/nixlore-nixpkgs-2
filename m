From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: init at 1.8.0
Date: Thu, 24 Feb 2022 10:24:42 +0000
Message-ID: <99330.rc813742627@nixpkgs.nixlore.dev>
In-Reply-To: <99330.rc799021629@nixpkgs.nixlore.dev>
References: <99330@nixpkgs.nixlore.dev> <99330.rc799021629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99330#discussion_r813742627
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

@MrcJkb Ahh that works! Thank you for the tip that's much cleaner now. You can see the change [here](https://github.com/NixOS/nixpkgs/compare/02859e85bad35b5ec1832fc8008d7ffdec0e279d..0202ad1ef92e385a5445092239ad1f1e1dc2cbf3).

The problem was that I was setting all of the flags you did including `-Dosgi.sharedConfiguration.area=$out/share/config` but didn't leave out `-configuration`.

It would be great if you and any others could test out the derivation and make sure it still works properly for their use cases @Jumziey @winston0410
