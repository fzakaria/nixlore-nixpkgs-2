From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] CorsixTH
Date: Thu, 12 Aug 2021 17:06:43 +0000
Message-ID: <124286.rc687930708@nixpkgs.nixlore.dev>
In-Reply-To: <124286.patch.2b421c0921d9@nixpkgs.nixlore.dev>
References: <124286@nixpkgs.nixlore.dev> <124286.patch.2b421c0921d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124286#discussion_r687930708
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/corsix-th/corsix-th.nix b/pkgs/games/corsix-th/corsix-th.nix
> @@ -0,0 +1,72 @@
> [...]
> +    if audioSupport then
> +      SDL2_mixer.overrideAttrs
> +        (old: rec {
> +          configureFlags = old.configureFlags ++ [
> +            " --enable-music-midi-fluidsynth-shared"
> +            " --disable-music-midi-timidity"
> +          ];
> +        }) else null;

```suggestion
  SDL2_mixer_fluid = SDL2_mixer.overrideAttrs
    (old: rec {
      configureFlags = old.configureFlags ++ [
        " --enable-music-midi-fluidsynth-shared"
        " --disable-music-midi-timidity"
      ];
    });
```
This is not evaled when disabled.
