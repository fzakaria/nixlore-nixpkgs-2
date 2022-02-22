From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: init at 1.8.0
Date: Tue, 22 Feb 2022 21:58:36 +0000
Message-ID: <99330.rc812392620@nixpkgs.nixlore.dev>
In-Reply-To: <99330.rc799021629@nixpkgs.nixlore.dev>
References: <99330@nixpkgs.nixlore.dev> <99330.rc799021629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99330#discussion_r812392620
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

@MrcJkb I agree with you on this and I think making the `-data` parameter a caller's concern is the right choice. However, the readonly configuration does not work. I added the option you suggested as well as several others mentioned [here](https://github.com/eclipse/eclipse.jdt.ls/issues/1823#issuecomment-1015422142). JDT LS still attempts to write logs to the config location:

```
The configuration area at '/nix/store/1dsx8w2aikc07209iymwlmwv9z5d4x1d-jdt-language-server-1.8.0/share/config' is not writable.  Please choose a writable location using the '-configuration' command line option.
```

There is also [this issue](https://github.com/eclipse/eclipse.jdt.ls/issues/1097).

If you still think this should work, perhaps you could try it out locally and send me the invocation that works.
