From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portmidi: add support for darwin
Date: Tue, 10 Aug 2021 08:42:44 +0000
Message-ID: <133328.rc685816779@nixpkgs.nixlore.dev>
In-Reply-To: <133328.patch.f29b9da698b7@nixpkgs.nixlore.dev>
References: <133328@nixpkgs.nixlore.dev> <133328.patch.f29b9da698b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133328#discussion_r685816779
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/portmidi/default.nix b/pkgs/development/libraries/portmidi/default.nix
> @@ -40,19 +56,26 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
> -  postInstall = ''
> +  postInstall = lib.optionalString stdenv.isLinux ''
>      ln -s libportmidi.so "$out/lib/libporttime.so"
> +  '' + lib.optionalString stdenv.isDarwin ''
> +    ln -s libportmidi.dylib "$out/lib/libporttime.dylib"
>    '';

```suggestion
  postInstall = let ext = stdenv.hostPlatform.extensions.sharedLibrary in ''
    ln -s libportmidi.${ext} "$out/lib/libporttime.${ext}"
  '';
```
