From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] catppuccin-papirus-folders: init at unstable-2022-12-04
Date: Wed, 11 Jan 2023 16:02:47 +0000
Message-ID: <207211.rc1067174625@nixpkgs.nixlore.dev>
In-Reply-To: <207211.r1244186836@nixpkgs.nixlore.dev>
References: <207211@nixpkgs.nixlore.dev> <207211.r1244186836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207211#discussion_r1067174625
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/catppuccin-papirus-folders/default.nix b/pkgs/data/icons/catppuccin-papirus-folders/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "catppuccin";
> +    repo = "papirus-folders";
> +    rev = "1a367642df9cf340770bd7097fbe85b9cea65bcb";
> +    sha256 = "sha256-mFDfRVDA9WyriyFVzsI7iqmPopN56z54FvLkZDS2Dv8=";
> +  };
> +
> +  buildInputs = [ bash getent gtk3 papirus-icon-theme ];

```suggestion
  nativeBuildInputs = [ gtk3 ];
```

The only build input that actually gets used is `gtk3` but it's used as a native build input for `gtk-update-icon-cache`
