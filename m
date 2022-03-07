From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundconverter: init at 4.0.3
Date: Mon, 07 Mar 2022 19:21:38 +0000
Message-ID: <152733.rc821028232@nixpkgs.nixlore.dev>
In-Reply-To: <152733.rc820551181@nixpkgs.nixlore.dev>
References: <152733@nixpkgs.nixlore.dev> <152733.rc820551181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152733#discussion_r821028232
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

Well, I really don't see WHY someone would want to change the `pname` of this derivation.

I see no reason why that would be useful in any way.
