From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xrdp: add support for audio
Date: Tue, 26 Sep 2023 23:30:29 +0000
Message-ID: <247256.rc1337875219@nixpkgs.nixlore.dev>
In-Reply-To: <247256.patch.03e575b0bb7d@nixpkgs.nixlore.dev>
References: <247256@nixpkgs.nixlore.dev> <247256.patch.03e575b0bb7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247256#discussion_r1337875219
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/xrdp/pulseaudio-module-xrdp/default.nix b/pkgs/applications/networking/remote/xrdp/pulseaudio-module-xrdp/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    install -m 755 src/.libs/*.so $out/lib/pulseaudio/modules
> +
> +    install -m 755 instfiles/load_pa_modules.sh $out/libexec/pulsaudio-xrdp-module/pulseaudio_xrdp_init
> +    substituteInPlace $out/libexec/pulsaudio-xrdp-module/pulseaudio_xrdp_init \
> +      --replace pactl ${pulseaudio}/bin/pactl
> +  '';
> +
> +  nativeBuildInputs = [ pulseaudio.dev autoreconfHook pkg-config ];

```suggestion
  nativeBuildInputs = [
    autoreconfHook
    pkg-config
    pulseaudio.dev # for pulse-config
  ];
```

is pulse-config correct?
