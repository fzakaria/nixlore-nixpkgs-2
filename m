From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundconverter: init at 4.0.3
Date: Mon, 07 Mar 2022 13:40:23 +0000
Message-ID: <152733.rc820712115@nixpkgs.nixlore.dev>
In-Reply-To: <152733.rc820551181@nixpkgs.nixlore.dev>
References: <152733@nixpkgs.nixlore.dev> <152733.rc820551181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152733#discussion_r820712115
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/soundconverter/default.nix b/pkgs/applications/audio/soundconverter/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +  '';
> +
> +  preCheck = let
> +    self = { outPath = "$out"; name = "${pname}-${version}"; };
> +    xdgPaths = lib.concatMapStringsSep ":" glib.getSchemaDataDirPath;
> +  in ''
> +    export HOME=$TMPDIR
> +    export XDG_DATA_DIRS=$XDG_DATA_DIRS:${xdgPaths [gtk3 gsettings-desktop-schemas self]}

Oh, I see. If that's the behavior of `rec` then indeed the path would not be effected and that would be an issue.

But that's not how it works:
```
 > nix repl .
Welcome to Nix 2.6.1. Type :? for help.

Loading '.'...
Added 15702 variables.

nix-repl> :b pkgs.soundconverter.overrideAttrs (_: { pname = "whatever"; version = "6.6.6"; })

This derivation produced the following outputs:
  out -> /nix/store/hwhs0fdi7h1iiglh3n9lql8p5r8110xp-soundconverter-4.0.3
```
Does `overrideAttrs` even work with `python3Packages.buildPythonApplication`?
