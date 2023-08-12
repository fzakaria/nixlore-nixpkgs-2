From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bespokesynth: update to latest commit
Date: Sat, 12 Aug 2023 20:16:28 +0000
Message-ID: <242698.rc1292475622@nixpkgs.nixlore.dev>
In-Reply-To: <242698.patch.bc42935fe312@nixpkgs.nixlore.dev>
References: <242698@nixpkgs.nixlore.dev> <242698.patch.bc42935fe312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242698#discussion_r1292475622
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bespokesynth/default.nix b/pkgs/applications/audio/bespokesynth/default.nix
> @@ -133,23 +131,27 @@ stdenv.mkDerivation rec {
> [...]
> -          libXrandr
> -          libXinerama
> -          libXcursor
> -          libXScrnSaver
>          ]}'
>      '';
>  
> +  env.NIX_LDFLAGS = "-rpath ${lib.makeLibraryPath ([

```suggestion
  env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isLinux "-rpath ${lib.makeLibraryPath ([
```

Otherwise this pulls in all of the X11 stuff on Darwin.
![image](https://github.com/NixOS/nixpkgs/assets/23431373/bba8cdbe-4eff-4f16-9bdd-bb48ae4450ab)
