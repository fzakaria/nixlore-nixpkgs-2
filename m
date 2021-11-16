From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snis: init at 20211017
Date: Tue, 16 Nov 2021 15:18:49 +0000
Message-ID: <142034.rc750380030@nixpkgs.nixlore.dev>
In-Reply-To: <142034.patch.2c3ee2223917@nixpkgs.nixlore.dev>
References: <142034@nixpkgs.nixlore.dev> <142034.patch.2c3ee2223917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142034#discussion_r750380030
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/snis/default.nix b/pkgs/games/snis/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    substituteInPlace Makefile --replace "OPUSARCHIVE=libopus.a" "OPUSARCHIVE=" \
> +                               --replace "-I./opus-1.3.1/include" "-I${libopus.dev}/include/opus"
> +    substituteInPlace snis_launcher --replace "PREFIX=." "PREFIX=$out"
> +    substituteInPlace snis_text_to_speech.sh --replace "pico2wave" "${sox}/bin/pico2wave" \
> +                                             --replace "espeak" "${espeak-classic}/bin/espeak" \
> +                                             --replace "play" "${sox}/bin/play" \
> +                                             --replace "aplay" "${alsa-utils}/bin/aplay" \
> +                                             --replace "/bin/rm" "${coreutils}/bin/rm"

```suggestion
    substituteInPlace Makefile \
      --replace "OPUSARCHIVE=libopus.a" "OPUSARCHIVE=" \
      --replace "-I./opus-1.3.1/include" "-I${libopus.dev}/include/opus"
    substituteInPlace snis_launcher \
    	--replace "PREFIX=." "PREFIX=$out"
    substituteInPlace snis_text_to_speech.sh \
      --replace "pico2wave" "${sox}/bin/pico2wave" \
      --replace "espeak" "${espeak-classic}/bin/espeak" \
      --replace "play" "${sox}/bin/play" \
      --replace "aplay" "${alsa-utils}/bin/aplay" \
      --replace "/bin/rm" "${coreutils}/bin/rm"
```
