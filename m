From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bespokesynth: update to latest commit
Date: Tue, 11 Jul 2023 09:06:30 +0000
Message-ID: <242698.rc1259443186@nixpkgs.nixlore.dev>
In-Reply-To: <242698.rc1259297545@nixpkgs.nixlore.dev>
References: <242698@nixpkgs.nixlore.dev> <242698.rc1259297545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242698#discussion_r1259443186
X-GitHub-Login: tobiasBora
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

Why should it be `env.`? Any variable in a derivation is automatically propagated to the environment variables… and in nixpkgs all but 2 programs use `env.NIX_LDFLAGS`:
```
$ rg "NIX_LDFLAGS =" | wc -l
193
$ rg "env.NIX_LDFLAGS =" | wc -l 
2
```
But it is indeed certainly linux specific I agree, since libX11 does not exists in MacOs, ~so I would propose:~
```suggestion
  NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isLinux "-rpath ${lib.makeLibraryPath [
    libX11
    libXrandr
    libXinerama
    libXext
    libXcursor
    libXScrnSaver
  ]}";
  ```
