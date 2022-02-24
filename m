From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: init at 1.8.0
Date: Thu, 24 Feb 2022 09:30:42 +0000
Message-ID: <99330.rc813696798@nixpkgs.nixlore.dev>
In-Reply-To: <99330.rc799021629@nixpkgs.nixlore.dev>
References: <99330@nixpkgs.nixlore.dev> <99330.rc799021629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99330#discussion_r813696798
X-GitHub-Login: mrcjkb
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

@matt-snider that's strange.
I have a package built from the milestone binaries [in my NUR repo](https://github.com/MrcJkb/nur-packages/blob/master/pkgs/eclipse-jdt-language-server/derivation.nix) that works fine.
It does have some additional flags that are not set in your launcher, namely:

```
-Dosgi.checkConfiguration=true 
-Dosgi.configuration.cascaded=true
```
And I use the `-Dosgi.sharedConfiguration.area` option instead of the `--configuration` flag.
Some of the flags you have set are missing in my wrapper, too (e.g. the module path configurations and the log level).
I don't have time today, but I hope to check out your branch this weekend and play around with it.
