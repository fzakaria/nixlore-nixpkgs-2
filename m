From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yices: drop symlink hack, avoid ldconfig on linux
Date: Sun, 31 Oct 2021 20:18:59 +0000
Message-ID: <143830.rc739871090@nixpkgs.nixlore.dev>
In-Reply-To: <143830.patch.bb55053bb55f@nixpkgs.nixlore.dev>
References: <143830@nixpkgs.nixlore.dev> <143830.patch.bb55053bb55f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143830#discussion_r739871090
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/yices/default.nix b/pkgs/applications/science/logic/yices/default.nix
> @@ -12,6 +12,12 @@ stdenv.mkDerivation rec {
>      sha256 = "1jx3854zxvfhxrdshbipxfgyq1yxb9ll9agjc2n0cj4vxkjyh9mn";
>    };
>  
> +  patches = [
> +    # musl las no ldconfig, create symlinks explicitly
> +    ./linux-no-ldconfig.patch
> +  ];
> +  postPatch = "patchShebangs tests/regress/check.sh";

This should be a multiline string.
