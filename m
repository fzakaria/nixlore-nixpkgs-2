From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] bespokesynth: 1.0 -> 1.1.0. Fixing issues with file loading
Date: Fri, 05 Nov 2021 10:08:21 +0000
Message-ID: <144708.rc743532030@nixpkgs.nixlore.dev>
In-Reply-To: <144708.patch.4ceb6608439a@nixpkgs.nixlore.dev>
References: <144708@nixpkgs.nixlore.dev> <144708.patch.4ceb6608439a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144708#discussion_r743532030
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bespokesynth/default.nix b/pkgs/applications/audio/bespokesynth/default.nix
> @@ -50,64 +29,57 @@ let
> [...]
> -    mkdir -p $out/share/applications/ $out/share/icons/hicolor/512x512/apps/
> -    cp ../../bespoke_icon.png $out/share/icons/hicolor/512x512/apps/
> -    substitute ../../BespokeSynth.desktop $out/share/applications/BespokseSynth.desktop \
> -      --replace "/usr/bin/" ""
> -
> -    runHook postInstall
> -  '';
> +  enableParallelBuilding = true;

Should be enabled by default when using CMake.

```suggestion
```
