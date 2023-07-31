From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgudev: fix cross
Date: Mon, 31 Jul 2023 16:04:05 +0000
Message-ID: <246362.rc1279534933@nixpkgs.nixlore.dev>
In-Reply-To: <246362.patch.89ed15464cdd@nixpkgs.nixlore.dev>
References: <246362@nixpkgs.nixlore.dev> <246362.patch.89ed15464cdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246362#discussion_r1279534933
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgudev/default.nix b/pkgs/development/libraries/libgudev/default.nix
> @@ -47,6 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    doCheck = true;
> +  mesonFlags = lib.optional (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) "-Dtests=disabled";

```suggestion
  mesonFlags = lib.optional (!finalAttrs.finalPackage.doCheck) "-Dtests=disabled";
```

`finalAttrs.finalPackage.doCheck` contains the result of the `doCheck` logic in make-derivation.nix
