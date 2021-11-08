From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synergy: 1.13.1.41 -> 1.14.1.32
Date: Mon, 08 Nov 2021 12:40:35 +0000
Message-ID: <145066.rc744686033@nixpkgs.nixlore.dev>
In-Reply-To: <145066.patch.de09da6cf0b2@nixpkgs.nixlore.dev>
References: <145066@nixpkgs.nixlore.dev> <145066.patch.de09da6cf0b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145066#discussion_r744686033
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/synergy/default.nix b/pkgs/applications/misc/synergy/default.nix
> @@ -22,20 +50,42 @@ stdenv.mkDerivation rec {
> [...]
> -  cmakeFlags = lib.optional (!withGUI) "-DSYNERGY_BUILD_LEGACY_GUI=OFF";
> +  cmakeFlags = lib.optionals (!withGUI) [
> +    "-DSYNERGY_BUILD_LEGACY_GUI=OFF"
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    "-DCMAKE_OSX_DEPLOYMENT_TARGET=10.09"
> +  ];
> +  NIX_CFLAGS_COMPILE =
> +    lib.optionalString stdenv.isDarwin "-Wno-inconsistent-missing-override";

```suggestion
  ];

  NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isDarwin "-Wno-inconsistent-missing-override";
```
