From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackvoxel: init at 2.5
Date: Sun, 23 Jul 2023 16:02:03 +0000
Message-ID: <242445.rc1271473854@nixpkgs.nixlore.dev>
In-Reply-To: <242445.patch.2e47793acbf4@nixpkgs.nixlore.dev>
References: <242445@nixpkgs.nixlore.dev> <242445.patch.2e47793acbf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242445#discussion_r1271473854
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/blackvoxel/default.nix b/pkgs/games/blackvoxel/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = "Blackvoxel";
> +    rev = "2.5";
> +    hash = "sha256-Uj3TfxAsLddsPiWDcLKjpduqvgVjnESZM4YPHT90YYY=";
> +  };
> +
> +  buildFlags = [ "BV_DATA_LOCATION_DIR=$(out)/data" ];
> +
> +  installFlags = [ "doinstall=true BV_DATA_INSTALL_DIR=$(out)/data BV_BINARY_INSTALL_DIR=$(out)/bin" ];

```suggestion

  src = fetchFromGitHub {
    owner = "Blackvoxel";
    repo = "Blackvoxel";
    rev = "2.5";
    hash = "sha256-Uj3TfxAsLddsPiWDcLKjpduqvgVjnESZM4YPHT90YYY=";
  };

  buildFlags = [ "BV_DATA_LOCATION_DIR=$(out)/data" ];

  buildInputs = [ glew110 SDL ];

  installFlags = [
    "doinstall=true BV_DATA_INSTALL_DIR=$(out)/data BV_BINARY_INSTALL_DIR=$(out)/bin"
  ];
```
