From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aplwrap: init at version 2.4
Date: Wed, 09 Feb 2022 02:45:47 +0000
Message-ID: <155700.rc802225347@nixpkgs.nixlore.dev>
In-Reply-To: <155700.rc802224036@nixpkgs.nixlore.dev>
References: <155700@nixpkgs.nixlore.dev> <155700.rc802224036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155700#discussion_r802225347
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/aplwrap/default.nix b/pkgs/applications/editors/aplwrap/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  nativeBuildInputs = [ autoreconfHook pkg-config makeWrapper ];
> +  buildInputs = [ gnuapl gtk3 gsettings-desktop-schemas ];
> +
> +  # Because aplwrap starts the apl binary using "apl", we need to add gnuapl
> +  # to path in the context of aplwrap
> +  # We need to set XDG_DATA_DIRS the error
> +  # 'No GSettings schemas are installed on the system' when changing settings
> +  postInstall = ''

May also need

```
  # Fixes error
  # Couldn’t recognize the image file format for file "*.svg"
  # at startup, see https://github.com/NixOS/nixpkgs/issues/56943
  strictDeps = false;
```

to fix that svg loading error, not sure, could be python specific.
