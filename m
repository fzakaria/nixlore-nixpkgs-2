From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedroid: init at 1.2.1
Date: Fri, 22 Jan 2021 09:44:55 +0000
Message-ID: <110433.rc562509715@nixpkgs.nixlore.dev>
In-Reply-To: <110433.patch.f3c09e4531ef@nixpkgs.nixlore.dev>
References: <110433@nixpkgs.nixlore.dev> <110433.patch.f3c09e4531ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110433#discussion_r562509715
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/SDL_mixer/default.nix b/pkgs/development/libraries/SDL_mixer/default.nix
> @@ -9,11 +14,13 @@ stdenv.mkDerivation rec {
> [...]
>  
>    configureFlags = [ "--disable-music-ogg-shared" ]
>      ++ lib.optional enableNativeMidi " --enable-music-native-midi-gpl"
> -    ++ lib.optionals stdenv.isDarwin [ "--disable-sdltest" "--disable-smpegtest" ];
> +    ++ lib.optionals stdenv.isDarwin [ "--disable-sdltest" "--disable-smpegtest" ]
> +    ++ lib.optional enableMusicMod "--disable-music-mod-shared";
>  
>    meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
