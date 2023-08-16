From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ragnarwm: init at 1.3.1
Date: Wed, 16 Aug 2023 05:53:40 +0000
Message-ID: <247909.rc1295409194@nixpkgs.nixlore.dev>
In-Reply-To: <247909.patch.0482394fe0eb@nixpkgs.nixlore.dev>
References: <247909@nixpkgs.nixlore.dev> <247909.patch.0482394fe0eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247909#discussion_r1295409194
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/ragnarwm/default.nix b/pkgs/applications/window-managers/ragnarwm/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  postPatch =
> +  let
> +    configFile =
> +      if lib.isDerivation conf || builtins.isPath conf
> +      then conf else writeText "config.h" conf;
> +  in
> +  lib.optionalString (conf != null) "cp ${configFile} config.h";

`nixpkgs-fmt` says this should be 1 indention level deeper.
```suggestion
  postPatch =
    let
      configFile =
        if lib.isDerivation conf || builtins.isPath conf
        then conf else writeText "config.h" conf;
    in
    lib.optionalString (conf != null) "cp ${configFile} config.h";
```

That's the way it is in `dwm` as well:
https://github.com/NixOS/nixpkgs/blob/8353344d3236d3fda429bb471c1ee008857d3b7c/pkgs/applications/window-managers/dwm/default.nix#L22-L28
