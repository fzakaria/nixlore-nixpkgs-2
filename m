From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundconverter: init at 4.0.3
Date: Thu, 10 Mar 2022 14:45:55 +0000
Message-ID: <152733.rc823795208@nixpkgs.nixlore.dev>
In-Reply-To: <152733.rc820551181@nixpkgs.nixlore.dev>
References: <152733@nixpkgs.nixlore.dev> <152733.rc820551181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152733#discussion_r823795208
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

Thanks for merging, but for future reference, what's the correct way to pass the version to `src` if not with `rec`?
