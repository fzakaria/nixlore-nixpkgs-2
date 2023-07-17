From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: init at 3.5.0
Date: Mon, 17 Jul 2023 16:58:15 +0000
Message-ID: <242681.rc1265651449@nixpkgs.nixlore.dev>
In-Reply-To: <242681@nixpkgs.nixlore.dev>
References: <242681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242681#discussion_r1265651449
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/collision/gi-crystal/default.nix b/pkgs/applications/misc/collision/gi-crystal/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    hash = "sha256-ij4U8BoSNHpkh5SmvoH5anGB/ZdvmC5zDwJCusR/s/c=";
> +  };
> +
> +  format = "make";
> +
> +  # Make sure gi-crystal picks up the name of the so or dylib and not the leading nix store path
> +  # when the package name happens to start with “lib”.
> +  patches = [ ./store-friendly-library-name.patch ./find_bindings.patch];

```suggestion
  patches = [
    # Make sure gi-crystal picks up the name of the so or dylib and not the leading nix store path
    # when the package name happens to start with “lib”.
    ./store-friendly-library-name.patch
    ./find_bindings.patch
  ];
```
