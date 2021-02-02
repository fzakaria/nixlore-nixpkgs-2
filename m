From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rt{audio,midi}: refactor
Date: Tue, 02 Feb 2021 09:07:02 +0000
Message-ID: <111621.rc568433215@nixpkgs.nixlore.dev>
In-Reply-To: <111621.patch.d8262fc7fb3f@nixpkgs.nixlore.dev>
References: <111621@nixpkgs.nixlore.dev> <111621.patch.d8262fc7fb3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111621#discussion_r568433215
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/rtmidi/default.nix b/pkgs/development/libraries/audio/rtmidi/default.nix
> @@ -11,21 +26,46 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
> -  meta = {
> +  nativeBuildInputs = [ cmake pkg-config ];
> +
> +  buildInputs = optional alsaSupport alsaLib
> +  ++ optional jackSupport jack
> +  ++ optional coremidiSupport CoreMIDI;

```suggestion
  buildInputs = lib.optional alsaSupport alsaLib
  ++ lib.optional jackSupport jack
  ++ lib.optional coremidiSupport CoreMIDI;
```
