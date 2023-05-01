From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] birdwatcher: init at 2.2.4, alice-lg: init at 6.0.0, nixos/birdwatcher: init, nixos/alice-lg: init
Date: Mon, 01 May 2023 17:02:20 +0000
Message-ID: <226830.rc1181722604@nixpkgs.nixlore.dev>
In-Reply-To: <226830.rc1173657839@nixpkgs.nixlore.dev>
References: <226830@nixpkgs.nixlore.dev> <226830.rc1173657839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226830#discussion_r1181722604
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/alice-lg/default.nix b/pkgs/servers/alice-lg/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    repo = "alice-lg";
> +    rev = version;
> +    hash = "sha256-BdhbHAFqyQc8UbVm6eakbVmLS5QgXhr06oxoc6vYtsM=";
> +  };
> +
> +  vendorSha256 = "sha256-SNF46uUTRCaa9qeGCfkHBjyo4BWOlpRaTDq+Uha08y8=";
> +
> +  ui = stdenv.mkDerivation {

When trying to do that nix-build complains about it not finding the ui attribute:
```
nix-build -A alice-lg
error: undefined variable 'ui'

       at /home/janik/Projects/nixos/nixpkgs/pkgs/servers/alice-lg/default.nix:71:13:

           70|   preBuild = ''
           71|     cp -R ${ui}/ ui/build/
             |             ^
           72|   '';
```

but I'm quite unfamiliar with passthru and the [manual](https://nixos.org/manual/nixpkgs/stable/#special-variables) isn't to helpful with this.
