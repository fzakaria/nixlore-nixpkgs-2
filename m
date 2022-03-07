From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundconverter: init at 4.0.3
Date: Mon, 07 Mar 2022 16:52:56 +0000
Message-ID: <152733.rc820902471@nixpkgs.nixlore.dev>
In-Reply-To: <152733.rc820551181@nixpkgs.nixlore.dev>
References: <152733@nixpkgs.nixlore.dev> <152733.rc820551181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152733#discussion_r820902471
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

Oh, you're right, `overridePythonAttrs` does work, and indeed it does fail then due to a schema error:
```
> (test.py:307): GLib-GIO-ERROR **: 16:45:35.619: Settings schema 'org.soundconverter' is not installed
```
