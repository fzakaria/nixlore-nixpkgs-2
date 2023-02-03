From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openboardview: macos support
Date: Fri, 03 Feb 2023 21:21:30 +0000
Message-ID: <214420.rc1096295102@nixpkgs.nixlore.dev>
In-Reply-To: <214420.patch.9b9a5b6d5fc6@nixpkgs.nixlore.dev>
References: <214420@nixpkgs.nixlore.dev> <214420.patch.9b9a5b6d5fc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214420#discussion_r1096295102
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/openboardview/default.nix b/pkgs/applications/science/electronics/openboardview/default.nix
> @@ -24,22 +28,31 @@ stdenv.mkDerivation rec {
> [...]
>        --replace "SDL2::SDL2main" ""
> +    substituteInPlace CMakeLists.txt --replace "fixup_bundle" "#fixup_bundle"
>    '';
>  
>    cmakeFlags = [
>      "-DCMAKE_BUILD_TYPE=Release"
>      "-DGLAD_REPRODUCIBLE=On"
> +    #"-DCMAKE_OSX_SYSROOT="

```suggestion
```
