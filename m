From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.bytewax: init at 0.15.1
Date: Thu, 09 Mar 2023 22:04:22 +0000
Message-ID: <219366.rc1131664958@nixpkgs.nixlore.dev>
In-Reply-To: <219366.patch.28b1c0c057b8@nixpkgs.nixlore.dev>
References: <219366@nixpkgs.nixlore.dev> <219366.patch.28b1c0c057b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219366#discussion_r1131664958
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bytewax/default.nix b/pkgs/development/python-modules/bytewax/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  nativeBuildInputs = [
> +  ] ++ (with rustPlatform; [
> +    cargoSetupHook
> +    maturinBuildHook
> +    pkg-config
> +    cmake
> +    gcc
> +  ]);

```suggestion
  nativeBuildInputs = [
    cmake
    maturinBuildHook
    pkg-config
    rustPlatform.cargoSetupHook
  ];
```

gcc is part of stdenv
