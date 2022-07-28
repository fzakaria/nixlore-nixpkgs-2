From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] chia: 1.3.1 -> 1.5.0
Date: Thu, 28 Jul 2022 13:24:26 +0000
Message-ID: <183100.rc932214337@nixpkgs.nixlore.dev>
In-Reply-To: <183100.patch.54cfd78d0a25@nixpkgs.nixlore.dev>
References: <183100@nixpkgs.nixlore.dev> <183100.patch.54cfd78d0a25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183100#discussion_r932214337
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chia-rs/default.nix b/pkgs/development/python-modules/chia-rs/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    cp ${./Cargo.lock} Cargo.lock
> +  '';
> +
> +  nativeBuildInputs = with rustPlatform; [
> +    cargoSetupHook
> +    maturinBuildHook
> +  ];
> +

```suggestion

  preBuild = ''
    # avoid ENOENT in maturinBuildHook
    touch wheel/Cargo.lock
  '';

```
