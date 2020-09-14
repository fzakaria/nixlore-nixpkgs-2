From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] amdvlk: 2020.Q3.4 -> 2020.Q3.5 and add 32-bit build
Date: Mon, 14 Sep 2020 12:54:47 +0000
Message-ID: <97976.rc487888890@nixpkgs.nixlore.dev>
In-Reply-To: <97976.patch.50733da4b0f1@nixpkgs.nixlore.dev>
References: <97976@nixpkgs.nixlore.dev> <97976.patch.50733da4b0f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97976#discussion_r487888890
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/amdvlk/default.nix b/pkgs/development/libraries/amdvlk/default.nix
> @@ -62,14 +65,23 @@ stdenv.mkDerivation rec {
>  
>    cmakeDir = "../drivers/xgl";
>  
> +  # LTO is disabled in gcc for i686 as of #66528
> +  cmakeFlags = if stdenv.system == "x86_64-linux" then [] else ["-DXGL_ENABLE_LTO=OFF"];

```suggestion
  cmakeFlags = stdenv.lib.optionals stdenv.is32bit ["-DXGL_ENABLE_LTO=OFF"];
```
