From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] catppuccin-papirus-folders: init at unstable-2022-12-04
Date: Wed, 11 Jan 2023 16:04:21 +0000
Message-ID: <207211.rc1067176492@nixpkgs.nixlore.dev>
In-Reply-To: <207211.r1244186836@nixpkgs.nixlore.dev>
References: <207211@nixpkgs.nixlore.dev> <207211.r1244186836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207211#discussion_r1067176492
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/catppuccin-papirus-folders/default.nix b/pkgs/data/icons/catppuccin-papirus-folders/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    sha256 = "sha256-mFDfRVDA9WyriyFVzsI7iqmPopN56z54FvLkZDS2Dv8=";
> +  };
> +
> +  buildInputs = [ bash getent gtk3 papirus-icon-theme ];
> +
> +  patchPhase = ''
> +    substituteInPlace ./papirus-folders --replace "getent" "${getent}/bin/getent"
> +  '';

```suggestion
  postPatch = ''
    patchShebangs ./papirus-folders
  '';
```

You only need to `patchShebangs` to get this script to run without bash and if you set `USER_HOME` and `DISABLE_UPDATE_ICON_CACHE`, it doesn't need `getent`

Also `postPatch` for that sort of thing is better than `patchPhase` (in case someone overrides with a particular patch file)
