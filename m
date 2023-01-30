From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: Pulse without pulseaudio
Date: Mon, 30 Jan 2023 16:10:53 +0000
Message-ID: <181350.rc1090837168@nixpkgs.nixlore.dev>
In-Reply-To: <181350@nixpkgs.nixlore.dev>
References: <181350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181350#discussion_r1090837168
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -53,8 +53,8 @@ in {
>        driSupport32Bit = true;
>      };
>  
> -    # optionally enable 32bit pulseaudio support if pulseaudio is enabled
> -    hardware.pulseaudio.support32Bit = config.hardware.pulseaudio.enable;
> +    # optionally enable 32bit pulseaudio support if pulseaudio is available
> +    hardware.pulseaudio.support32Bit = config.hardware.pulseaudio.available;

This will really only have an effect when PulseAudio is enabled:

https://github.com/roberth/nixpkgs/blob/64a8896374a5c1faa611b392e0ab2a631c556667/nixos/modules/config/pulseaudio.nix#L242-L248

For PipeWire, we will probably need to set `services.pipewire.alsa.support32Bit` instead.
