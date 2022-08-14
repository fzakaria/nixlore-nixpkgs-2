From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ppsspp: add SDL and headless
Date: Sun, 14 Aug 2022 04:18:53 +0000
Message-ID: <186441.rc945226515@nixpkgs.nixlore.dev>
In-Reply-To: <186441.patch.a3cdf49dbf54@nixpkgs.nixlore.dev>
References: <186441@nixpkgs.nixlore.dev> <186441.patch.a3cdf49dbf54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186441#discussion_r945226515
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/ppsspp/default.nix b/pkgs/applications/emulators/ppsspp/default.nix
> @@ -1,72 +1,128 @@
> [...]
> -    substituteInPlace git-version.cmake --replace unknown ${src.rev}
> +    substituteInPlace git-version.cmake --replace unknown ${finalAttrs.src.rev}
>      substituteInPlace UI/NativeApp.cpp --replace /usr/share $out/share
>    '';
>  
> -  nativeBuildInputs = [ cmake pkg-config python3 ];
> +  nativeBuildInputs = [
> +    cmake

```suggestion
    cmake
    copyDesktopItems
```
