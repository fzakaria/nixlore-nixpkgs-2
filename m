From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkchromecast: add qt5.qtwayland
Date: Wed, 19 Jul 2023 02:57:56 +0000
Message-ID: <238002.rc1267484326@nixpkgs.nixlore.dev>
In-Reply-To: <238002.patch.50fe7ed8d635@nixpkgs.nixlore.dev>
References: <238002@nixpkgs.nixlore.dev> <238002.patch.50fe7ed8d635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238002#discussion_r1267484326
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mkchromecast/default.nix b/pkgs/applications/networking/mkchromecast/default.nix
> @@ -27,17 +28,18 @@ let packages = [
> [...]
> +  src = fetchFromGitHub {
>      owner = "muammar";
>      repo = "mkchromecast";
>      rev = "0de9fd78c4122dec4f184aeae2564790b45fe6dc";
>      sha256 = "sha256-dxsIcBPrZaXlsfzOEXhYj2qoK5LRducJG2ggMrMMl9Y=";
>    };
>  
> +  buildInputs = lib.optional stdenv.isLinux qt5.qtwayland;

```suggestion
  buildInputs = lib.optional stdenv.isLinux qtwayland;
```
