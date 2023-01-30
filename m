From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: Pulse without pulseaudio
Date: Mon, 30 Jan 2023 16:21:12 +0000
Message-ID: <181350.rc1090851813@nixpkgs.nixlore.dev>
In-Reply-To: <181350.rc1090837168@nixpkgs.nixlore.dev>
References: <181350@nixpkgs.nixlore.dev> <181350.rc1090837168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181350#discussion_r1090851813
X-GitHub-Login: roberth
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

Right, so this change is a no-op. I'll revert it.

> set `services.pipewire.alsa.support32Bit` instead.

That will be up to the user. I don't think generalizing this would be particularly helpful, so I don't think this PR can help with that.
