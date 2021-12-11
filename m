From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] indicator-sound-switcher: init at 2.3.6
Date: Sat, 11 Dec 2021 04:34:01 +0000
Message-ID: <147413.rc767087842@nixpkgs.nixlore.dev>
In-Reply-To: <147413.rc759563551@nixpkgs.nixlore.dev>
References: <147413@nixpkgs.nixlore.dev> <147413.rc759563551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147413#discussion_r767087842
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/indicator-sound-switcher/default.nix b/pkgs/applications/audio/indicator-sound-switcher/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    librsvg
> +    libayatana-appindicator-gtk3
> +    libpulseaudio
> +    keybinder3
> +  ];
> +
> +  makeWrapperArgs = [
> +    "--prefix LD_LIBRARY_PATH : ${libpulseaudio}/lib"

I think it may be possible to instead of letting the python library reference to an arbitrary libpulse.so.0, instead explicitly reference to `${libpulseaudio}/lib/libpulse.so`.

This avoids LD_LIBRARY_PATH to unintentionally propagate to other processes if indicator-sound-switcher executes other programs.

Possibly byI looked at the project and it might be possible to 'patch' lines like:

https://github.com/yktoo/indicator-sound-switcher/blob/e0a159b349580da21809fe6b9b0a221c47317bf4/lib/indicator_sound_switcher/lib_pulseaudio.py#L7

The CDLL call loads the library, so that argument could be changed.

Patching could be done using `substituteInPlace` in `postPatch`.
