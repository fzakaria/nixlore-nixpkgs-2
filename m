From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bespokesynth: update to latest commit
Date: Tue, 11 Jul 2023 07:19:48 +0000
Message-ID: <242698.rc1259297545@nixpkgs.nixlore.dev>
In-Reply-To: <242698.patch.bc42935fe312@nixpkgs.nixlore.dev>
References: <242698@nixpkgs.nixlore.dev> <242698.patch.bc42935fe312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242698#discussion_r1259297545
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bespokesynth/default.nix b/pkgs/applications/audio/bespokesynth/default.nix
> @@ -133,23 +131,20 @@ stdenv.mkDerivation rec {
> [...]
> -          libXrandr
> -          libXinerama
> -          libXcursor
> -          libXScrnSaver
>          ]}'
>      '';
>  
> +  NIX_LDFLAGS = "-rpath ${lib.makeLibraryPath ([ libX11 libXrandr libXinerama libXext libXcursor libXScrnSaver ])}";

I think this might have to be `env.NIX_LDFLAGS` & Linux-specific (not tested), and I'd prefer to have the libs across multiple lines
```suggestion
  env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isLinux "-rpath ${lib.makeLibraryPath [
    libX11
    libXrandr
    libXinerama
    libXext
    libXcursor
    libXScrnSaver
  ]}";
```
