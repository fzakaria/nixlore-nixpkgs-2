From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] tree-wide: convert rust with git deps to importCargoLock
Date: Sat, 25 Mar 2023 23:57:29 +0000
Message-ID: <221716.rc1148451291@nixpkgs.nixlore.dev>
In-Reply-To: <221716.patch.f8cbc3c28113@nixpkgs.nixlore.dev>
References: <221716@nixpkgs.nixlore.dev> <221716.patch.f8cbc3c28113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221716#discussion_r1148451291
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/citations/default.nix b/pkgs/applications/misc/citations/default.nix
> @@ -28,10 +28,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    };
>  
> -  cargoDeps = rustPlatform.fetchCargoTarball {
> -    src = finalAttrs.src;
> -    name = "${finalAttrs.pname}-${finalAttrs.version}";
> -    hash = "sha256-Kounxi4JxoU4+rWMWNB8rzTyG3MDKYD0OzYfAHwm6bY=";
> +  cargoDeps = rustPlatform.importCargoLock {
> +    lockFile = ./Cargo.lock

```suggestion
    lockFile = ./Cargo.lock;
```
