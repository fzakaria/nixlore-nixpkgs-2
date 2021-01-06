From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: improve assertion messages
Date: Wed, 06 Jan 2021 17:49:01 +0000
Message-ID: <108541.rc552854885@nixpkgs.nixlore.dev>
In-Reply-To: <108541.rc552425770@nixpkgs.nixlore.dev>
References: <108541@nixpkgs.nixlore.dev> <108541.rc552425770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108541#discussion_r552854885
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire.nix b/nixos/modules/services/desktops/pipewire.nix
> @@ -93,11 +93,11 @@ in {
>      assertions = [
>        {
>          assertion = cfg.pulse.enable -> !config.hardware.pulseaudio.enable;
> -        message = "PipeWire based PulseAudio server emulation replaces PulseAudio";
> +        message = "PipeWire based PulseAudio server emulation replaces PulseAudio. Disable `hardware.pulseaudio.enable`";

Depending on the desktop environment you're using, you might just need to remove `hardware.pulseaudio.enable = true` since it's disabled by default. Although, if you're using something like gnome, you will have to explicitly set it to `false`, because it automatically enables it: https://github.com/NixOS/nixpkgs/blob/4746e1717f082663813861046c2774f395402bda/nixos/modules/services/x11/desktop-managers/gnome3.nix#L270

Do you think there's a clearer way to state this?
