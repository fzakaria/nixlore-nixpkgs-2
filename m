From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: set version to a valid datetime string
Date: Mon, 10 May 2021 23:07:25 +0000
Message-ID: <121786.rc629738366@nixpkgs.nixlore.dev>
In-Reply-To: <121786.patch.f05000302a03@nixpkgs.nixlore.dev>
References: <121786@nixpkgs.nixlore.dev> <121786.patch.f05000302a03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121786#discussion_r629738366
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/minio/default.nix b/pkgs/servers/minio/default.nix
> @@ -18,7 +23,7 @@ buildGoModule rec {
>    subPackages = [ "." ];
>  
>    patchPhase = ''
> -    sed -i "s/Version.*/Version = \"${version}\"/g" cmd/build-constants.go
> +    sed -i "s/Version.*/Version = \"${versionTimestamp}\"/g" cmd/build-constants.go

```suggestion
    sed -i "s/Version.*/Version = \"${lib.replaceStrings [":"] ["-"] version}\"/g" cmd/build-constants.go
```
