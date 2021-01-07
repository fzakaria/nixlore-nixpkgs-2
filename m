From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: improve assertion messages
Date: Thu, 07 Jan 2021 16:10:36 +0000
Message-ID: <108541.rc553426592@nixpkgs.nixlore.dev>
In-Reply-To: <108541.rc552425770@nixpkgs.nixlore.dev>
References: <108541@nixpkgs.nixlore.dev> <108541.rc552425770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108541#discussion_r553426592
X-GitHub-Login: SuperSandro2000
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

You see the problem? The message is unclear.

```
PipeWire server emulates and replaces PulseAudio. This option requires `hardware.pulseaudio.enable` to be set to false.
``
