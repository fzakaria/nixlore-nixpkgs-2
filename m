From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katago: 1.11.0 -> 1.12.3
Date: Fri, 13 Jan 2023 18:05:02 +0000
Message-ID: <210246.rc1069793783@nixpkgs.nixlore.dev>
In-Reply-To: <210246.patch.e7f450a5f789@nixpkgs.nixlore.dev>
References: <210246@nixpkgs.nixlore.dev> <210246.patch.e7f450a5f789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210246#discussion_r1069793783
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/katago/default.nix b/pkgs/games/katago/default.nix
> @@ -14,28 +14,62 @@
> [...]
>  # N.b. older versions of cuda toolkit (e.g. 10) do not support newer versions
>  # of gcc.  If you need to use cuda10, please override stdenv with gcc8Stdenv
>  stdenv.mkDerivation rec {
>    pname = "katago";
> -  version = "1.11.0";
> -  githash = "d8d0cd76cf73df08af3d7061a639488ae9494419";
> +  inherit version;
> +  githash = mixin.${version}.githash;

```suggestion
```
